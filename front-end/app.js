async function loadAccounts(game = "") {
  try {
    const response = await fetch(
      `http://localhost:3000/api/accounts?game=${game}`,
    );
    const accounts = await response.json();
    const container = document.getElementById("account-list");
    container.innerHTML = "";

    if (accounts.length === 0) {
      container.classList.remove("grid-container");
      container.innerHTML = `
        <div class="empty-category">
          <p>Không có sản phẩm nào trong danh mục này.</p>
        </div>
      `;
      return;
    } else {
      container.classList.add("grid-container");
    }

    accounts.forEach((acc) => {
      const card = document.createElement("div");
      card.className = "account-card";
      card.innerHTML = `
        <div class="card-thumb">
            <img src="${acc.image_url}" alt="Thumbnail" loading="lazy">
            <div class="badge">${acc.acc_type}</div>
        </div>
        <div class="card-content">
            <h3>${acc.game_name}</h3>
            <p class="desc">${acc.description}</p>
            <div class="price-row">
                <span class="status">Sẵn có: 1</span>
                <span class="price">${Number(acc.price).toLocaleString()} đ</span>
            </div>
            <button class="buy-btn">Mua ngay</button>
        </div>
      `;
      container.innerHTML += card.outerHTML;
    });
  } catch (error) {
    console.error(error);
  }
}

window.onload = () => loadAccounts("");
