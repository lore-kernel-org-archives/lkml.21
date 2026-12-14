Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214216;
	b=zUvrlB5u8NOaPRTpkO4iVDOAIYZAMhTq4FW4sNLsBHmpGZCaDljrzRcBfVv4/TI59AxA
	 FnKxCryGP3L4A/r05BPOe8DpWVXqzUNqZuo70adGYkI0+72M67oemknnWDfawLU06mRA9
	 83vJiG3FXZ+lbDQZkRfpYEUm7v4xwPz+lmnqLAIxqJOytA9FC7T8XZHFPkxgzR4bWXbzO
	 bMV73siqXVndrxWuu0wHJQP0jzmuj25i8obtVcCDe+grEzY8nYrRrxD22lSHqzqmAGM+6
	 JqjNo/3mSzgPT4ajreiZ+kIw4aa9uMjt8tpvbnSzZQVLl7HSSJHr49IvvO9swXw0DKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
	b=QTuUiEdFqKqxkIdKTOAt1qxw8BP8eq1FCy4fLjCSEGrS/d46eITs76wC62EtukNicdBq
	 eyARExGGDUiSFB7qzcjcvkmalDbFHXQvidHcE0QP4UhG2OuXerx5irmcPLLEc+XSkwLhi
	 N62wDPves7R0OfCgh282S5LPcYNi5XPjgTKJAl+v223Xg6V6YM6q4YKA/RUDjA/86svfO
	 xzRRcZo8R5vujAtDRGUhJCNCR+0qN/BR1HBXeQ2kfZNesmg13PJE/U/K9R7sZwrGEWgPM
	 PcxCAp97lxW1TZ4w/JZativl3XSO9dzlqpA9+Rtsl8bFr6ta4hPtYL8LR6QMx23bOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erM1ZRR5;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDAD606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDAD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erM1ZRR5
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b30ed75a1so1915612eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214215; x=1797819015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=erM1ZRR5wWTXvL5kN+jtVlAqcnP4pp5jWc/GytUtrVDvNFlEawXxGRLCAVSF3QxBL2
         HeDKBYSfHrN3di3TY7Dv/cyH8h9Q7a46ZCQENj3cS9BbVExfqH9v/Rb4yp93WUN92+T+
         9irmRfBgq8mabYLZnJGTEn/l8lqKE4dcU3bXoD83NQrUIDRyhpf+oROk4Uo6+yg/FaIq
         zf7dsiuaSlPmxfwEMts1sogf2AVzn0EC22fegTzPiIc/wOCKw3aYqtyEHsh5m2q2yLXm
         6NGR2QbQH+wNj0CyndHfXMMV98kxr3xOxe3huqJ1mLfhKxCFC9zH7UTrwKoLrtFC05Wf
         cVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214215; x=1797819015;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=pKcwxg8LxJsTIVhhKWHibrLPXA08JQX0thHERvHyUTGJTm+pvXmX0tO6PscLfo0kvR
         c9Q3rXn1Y7K5MTytzcswFVFv/aNqtLaZtxk685bSksLXcEL/Dv0Ax3iwgj44GaCXh8iP
         INUuxEFV8E0q4P33oL6moSkgRgOrx6LG82AlYF/NZU0d10oDXNh3CE2HxWYcd0Cd4FR7
         SM+Xw0BuZb+kCNzhnBS71NLGWoafkIDZ/Zh0ynUNDJX3LBIvIrbiJcwpUOan0AGx8yZ0
         gstI1hEXAw3k0IbxGf7tS7VYuHAkn4LC7g7Zwi6sS0/oWr17r4KEswaWzc8s+vOb5reQ
         mHfw==
X-Forwarded-Encrypted: i=1; AL+hErGClQNQE5D+TrjgmyPngiBL6kq0kPek+Di1OVby3ZmCuelA1wMK4sRU39kJQMLESi1DBGccJqsWB708c9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gk6rrtH/1lCmKrryliSbDi2Mma8kmYccfArKMfhldYBu9RLK/
	OPJe9bihFihMoj01Px5VEYi2bYZaFKu7EKJkTM6U0q8vsBrRW9hcN//9
X-Gm-Gg: AZFdTZd9wMtecGI7ideF6N37NfmYEKfJJ/eSyZAb58J1XVt/ptEHExF9Qc5OSJNhhSl
	CboZYF+dDhsxZIeBFs3nIUzqFqfLHVuJZVJ0WWGUmKglfP7aDVx2YMrVQnBDXSFtGXP+2MN1ZgS
	Hcy5OnHKAsQN9Kj1KckR0Y7rZqpjhBFWUBP/wzqm2/NN17l4Y/29z+UtQM8uBdiekdL6txAQMmL
	fL1YQAOin+ciGPfYEJpD0TT6VuBOB3Uitlg26w5eIlZ1bjOdbX9PuDr2J7LAHNOL+2QUKLXpD83
	dFXlWtpAbBaljq4mrjS9cletLYdshCJfs2lceJLOEO9XgngY8DO5VH5a67ikAdPcuzV57kJJHD7
	wFmykBtwm/dLc2YCVX5PjZsnadzBomm5X/n3haQjP3NZuImqZSI1aLhZDGKv47/KVWVEwBJpGvK
	S3Eh8Uj4SxNu6m3XIW7UTXDfOfQVlNeQacqaKROxNCHwL+eadeT5dG02WZqXcjI0YPn6zfdF6gB
	FEeY4MkGkXqSSnAfiUt49r+90hNyD588lSB6jQ6Z/u/YWbgeTe6bbBzDG9K9ZSjflAVBKgbSnu1
	/2wA21b2B3cG+aIIAQZ43VNW4SYhAUTeIYwxxTjEGsPWu4R343QHH2dmMy31CT9zMmQD3AiEZYi
	tGFI33hxUvzzBa9Ksf0dteNjiSGH40Q==
X-Received: by 2002:a05:6820:a09:b0:70a:4053:52d5 with SMTP id 006d021491bc7-71c621cd40bmr5443041eaf.10.1797214215101;
        Sun, 13 Dec 2026 18:10:15 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm6366938eaf.3.2026.12.13.18.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:14 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Paul-PL Chen <paul-pl.chen@mediatek.com>,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	Olivia Wen <olivia.wen@mediatek.com>,
	Fei Shao <fshao@chromium.org>,
	Chen-yu Tsai <wenst@chromium.org>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] mailbox: mtk-cmdq: Fix error resume address and early task completion
Date: Sun, 13 Dec 2026 21:10:12 -0500
Message-ID: <20261214021012.2367474-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error resume address
      commit: 5a131f7354f1
[2/2] mailbox: mtk-cmdq: Wait for GCE to take the chained jump
      commit: 57d326fdf9a7

Best regards,
Jassi
