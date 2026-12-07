Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685008;
	b=h1wUkwYUg2/FI8UDPI8t/5+IR5i8R0fZNsBmfmutlClCUonlXOp1gtoYB3UtLU7AR7Nk
	 mFERKlxjX9T3LnUg5oUwnpuXyjz9jCNX3x2fyR4wRRvIPZGxJSXlncpWlRx7oksNBRhgJ
	 Hw+OW/BMYVt6QVPbYnL8xjnM182HD2W/8zMISERTGOp7H3ms+u75p9U3zKqR5Y4VvlWWb
	 0dOeuMuGtwks8R5hb+N8+MKLA9t2YtejWMn8S8amKtwd3xxCttuQzVJQgMgxkdjcEFgE1
	 IZ16fitngoXc4VAAMJCXIzDmAnPnTzeiAcFY3ulbcs2+v9eSFCsRujLzELJuPdotcvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
	b=CuCMeWryj7d7iwJXm+Jy7qqxgpw15HchIcwS9dJmVAwt/LtOZfCxElg6kWG80WFNFs+t
	 uuW3ayvp0yNSLZPSY0dNnb5IeW3mu8n8zKp+lRJ63EG4yAMJWimnOscKxo5fP9e2fqQaq
	 QB9noi0v/9ht2NsFOmG5YvZSpdeYeovjN8eqCcGVyg3IJkQ6CV5h45gVjqDuS7u3Sm0VF
	 1+yNKZQisA6puoRCI9ybrsSEik+Rimx/wH0jhHKiWoKH+1R3jr58DjCj46Ffb6xXXhKv8
	 1clQ+oxL7MVJ38AGLGYfWwJChStctj9dKqPfP7LqA3OlnhyncQiY3qwRFDsDSM3v7Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EE/Xjq1w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBE8606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EE/Xjq1w
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so4856055a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685007; cv=none;
        d=google.com; s=arc-20260327;
        b=ke9JV01NaQ/Nm7UbH4leMETy0OtuYTK6mxn3VhEtW6jr7GmUc0USkODQ+BkDUUn/jG
         S5rArE8FPHvorJCJQzWEt5FOBTgVeMuTh/cyEWLIeQYNOz5Yab9sY14Q7S6iwDnw98ta
         bS1H4pdZy0q4Zgbtlc5hqDTTj48EU14sPEK8cagy/zV2ycIRT2E9lsekIjkxKjp/yXdU
         vj+lTKx28PiAdZ6X8TpWjqnv7ZQpVy5o43c08mJAcMvedpmcn/LJuP66hdyaK/KmevBK
         Anw/vIUVKTnOEXLzjAmvoxSoMPySdhcf+vPiyhhwdu+86lA6JbGOd1ErufKI4NQK75mb
         Y+nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        fh=mBvamuJME8nQEph7hGww3jZEjMAb03/aYUfu2OURWPU=;
        b=BgcK0ABY1lR1FVl8aToa8ogJlt/24CloilBm0sP/pv1IZFdCkauOy8bwDttYwbZVoR
         P28fqZ9Z0edSo4PspBNf++iOq/H1/Ji9INIHPj+nq1qHuR6xYBcI2i4VDReJOjjgP2vm
         6cZNZjPP7A8PuHYyKy4HKKj6CjXjDZFqgLEqjz0OxZ+H05h9CBD8ns1uf6kZxr1/eOYO
         JPBdTgIjifEEeXzTbPgYtr6hLU33QLtpfGj+8CcHdQFkzueOWrAJqTMPUIQsFg9EgRVx
         99JqNBzR8VWIvMYTKF8nfrDiYlFzX2ZWocfGLYzHVn13y4ReC7arnQxyf1mZf3q5JUy/
         /2RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685007; x=1797289807; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        b=EE/Xjq1wZ44BJXzt0u/3KpObYMRkMgs92gD1dpmOinDps0ZC1P4y6WACk31vxJfeBj
         RdU+gILRcepPOPBWd7NlKm4Gegkov+UA90g+MCCr2apG15VssNFlklhyPcp9tDOBmpxt
         L7W8NJOyAyb8bCWO8By8IFMOMqu55ECtKk7FwahWRMu4asDjOjR5kkO1m59NBlXiWFG6
         BXUKZB1bqVBq4T5cap83f1/ERNWRB2wt1nZNvz+QsDawMoL5yu2ACBixm5GmhmsZZOyd
         2ECh92/ehZksN0QodwXv8fLWq2Ez7mUI/GBZFi2xLaxwUu5HhFWm3wtnCoD8IPzpfu0H
         UtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685007; x=1797289807;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        b=Yes2omB+pijw7CI1eW+wdQKDfyuMMHz6CwafkW9c3W+vXb1rsHwutQBLm1jTmvHi9s
         dn8Py3GVe8tXag7FEYEuk5/PwscFdJxgYiOaD8ufue0GnKQ69mmrSjs4t6+3MTVQp7qj
         8xUZF5IrJ5CArhgbujcFSfG4uZ880tlBAd6tXbHSijtrtWMl/Nb7s2e2D9fz0lNkIzMT
         HPxKiUSLvYSVgoBul+6Aid5703QpeJJ0dQ/dzauTV9kV2QJZ8WC5y7k+mmacZ04IiVWX
         Zf5kJ9cPoaO/fsL3rgAi3DN5+VMC/KqT3q9RBHvfOsmnT46aDf6upjxobf4CjnVcgxa4
         9+4w==
X-Forwarded-Encrypted: i=1; AL+hErHJB3pXtckuoYbeXLE7WxzuuRNLFT3wVQJ3HgL+7eLOb9R4yQS5GHMD6IrYp9S84GvHnVmhdkk2SJYI+k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKfBlC3cjQjyvqC/Q1oRi3vRBKmK2ApRpt3Dh8SpLp+ZKbcayI
	jCbK+DxpWP6hBp1xxYYI0TD7enxLFc/FCQYNU3fVepWk/FejfBAcPBdTHGgV2JAKuTJfkyr/DcL
	xTX8nYfXXgvHQRcLrw27Oa0GwKz1OpkE=
X-Gm-Gg: AZFdTZe7mTLosVrhocv8XxTUInlEoKh4pRQECZIf+rSqcWm4GAEPVTwuhTs/7rg5zG5
	2Y//ql1rtHX3ywODMyvAX+k7gpoGheY8qX3hYK8/8TgYkcyEwhtsa9cQtlkW5vkzajRdRtzwxX7
	NwjE2kEoAzJks3KvLgRZ6mHpxgyIOelHfBvD//vYj8TOKMVEoCdfUxuI9R1fpnrkZoM5F6YteFx
	VvjIzp1zb838pdh2VIdeSIzfmZRbkrLSfnXqFD59n+yq2MXaA7UR2jypuskXPjF1GY7Q/k7nLEM
	9Xna1yBOSudsr8RvUWuMjgjnl/kom1R7qDk9K+rOkz27pn/4zMqaxRsJUNNwlu2tIpskCk5zn4F
	gfGee/7jTBxzKQqQm10XQNj3wMtKRwrn2Mn9NhGPGMj+CwKwq4i4ViPzWwC9jQkHAiORxpZ1cO6
	Q0uKWl7B87PsH7piBHTFyH6QfiKaBXF0IjkJfZg6+Rt+cqD2Mt
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id
 4fb4d7f45d1cf-6bd2fdd4ed3mr2571414a12.42.1796685006812; Mon, 07 Dec 2026
 15:10:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:10:30 +0300
X-Gm-Features: Aa3M54rS5_Nnzogjf7wg0-rbDVgFbWtQJx3xl03qiPXHPMiU0S7i0suZG0RPPXs
Message-ID: <CAMnMt5bpp4MrjVDkCiVE=hsKqkJAfynRFNweWCNDuCrrcz3z8A@mail.gmail.com>
Subject: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 68671e8b71f62e6d82009d098bf1764b7fd3d8d3 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:16 +0300
Subject: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()

Use READ_ONCE() when polling device-written RX status descriptors and
TX hw_consumer indices, and issue dma_rmb() before reading the rest of
the descriptor or freeing completed TX buffers.

Only execute dma_rmb() in netxen_process_cmd_ring() when there are
actually TX completions to process (sw_consumer != hw_consumer),
avoiding the barrier on the common RX-only interrupt path.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index ab5e6f2a33fa..f8414c2e2db0 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -1703,11 +1703,12 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)

  while (count < max) {
  desc = &sds_ring->desc_head[consumer];
- sts_data0 = le64_to_cpu(desc->status_desc_data[0]);
+ sts_data0 = le64_to_cpu(READ_ONCE(desc->status_desc_data[0]));

  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ dma_rmb();
  prefetch(&sds_ring->desc_head[get_next_index(consumer,
      sds_ring->num_desc)]);

@@ -1799,7 +1800,10 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  return 1;

  sw_consumer = tx_ring->sw_consumer;
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
+
+ if (sw_consumer != hw_consumer)
+ dma_rmb();

  while (sw_consumer != hw_consumer) {
  buffer = &tx_ring->cmd_buf_arr[sw_consumer];
@@ -1853,7 +1857,7 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  * There is still a possible race condition and the host could miss an
  * interrupt. The card has to take care of this.
  */
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
  done = (sw_consumer == hw_consumer);
  spin_unlock_bh(&adapter->tx_clean_lock);

-- 
2.55.0
