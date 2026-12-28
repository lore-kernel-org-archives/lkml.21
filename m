Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437633;
	b=pKMzBH0G3Dm1TwdMTiYYOhPkN8Kjhvk98966uD1rVDz+N+GLWCpbgRk/P3c/SK4h7Vl5
	 htVGOWyA4BcTXQPJ6ZQGZDgQeD9MsU4kO05/M4cwtjX4I/eaa5v44sQOyVSHcX61x/m9v
	 hOUhxYveJRURqKTgUFrNzyv1VBiUR9Wn/VblucMCO1gbnTUN24cAuE3bcv1U4Xce0MAHb
	 K5kJIC7hyeTjtAn8aH8jdSFxFpEmj5YuhETYQVRt1sXnnXFRZaF9vYJI3AsEgKPUlNNjo
	 +HY4KVlo1umWwNiNPyqCSVpOz+xFsF7mYY/xeWs1ZOQ3VuUDuysV6SrHZhBUWa/0T5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
	b=zOpBLstF0WoDfUjFKhDAWVvezr+hTR7fbubtsF7sDV0q+tEUttmNzqTqK7yv4WAQndkX
	 sn2M3lZH+Hli/CjGY+W8W4W4ZHtFzJ+4Gae5crAnOP+JavXfJsmdGDVkub6zUhmBPnIs8
	 VB74p1XFNXDnMx6PsElD8FU+6JLNMl/uTXLU9lLFTxMRd37zl0FEunYsd5hS2wym/HKNX
	 p0nuzJ6wcAkJSKd+ykKWzQhqfVgs5HY3gpSBFm8JdTGkEM+WXAwvE2IcwYfT7Qa7Ymd2x
	 DyOY4laq5yslIH6nbFyT5sl6WVv1HQWj+RDFt22fafM2EFcx1y3IZclMOlQQ8owzKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0+7HQhR;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F85606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F85606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0+7HQhR
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so5897407c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437632; x=1799042432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
        b=M0+7HQhRAqR+wcw3vLQQxKuMbo1Ix6JgGUMtO78ehI2lSwbpa5jSJN7XHHNPwur/sB
         sQeC5ChkaAi3H26lU+zrbIkiIw90tejcPuoj4qGSDMLVQtFqDgXGUO9s+9j0gXELojev
         VLMACjaMXCDmFLt91/GdpUdW1alYpQE4NsE+hVvlra+haOTGKrjqo2pERqK84afCr3eD
         Hd7JdguFRpQxtwbzpdh4oVYFIVznKjGa7F1bNjypofK7Mrk4cX7/qfQqkNI++f5lHVEy
         QBGAqgpSnDdbZLiQvmuHc51bfIJCQ1kE7+RorEIXoHrw9xk7JrvQyQ/+pa+NM83uSby1
         1FEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437632; x=1799042432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
        b=Qnre+oydWthSl2rYXwfYEb29RvdcJu3foEgmN9frDuhUA52o9l2ZfNvPfBoP9KfS8C
         y6IMusiu0X2uHv4BCWd2S5EAU4uE0UYiqZ+Y3dp3J5NQKXdW0n+coOgeM4g1zL0IfdM3
         JL1SraygEQeCV0/pjo9wTNcX32eIUjN4q51gfI+qHuwpy31JcuAueUKrgXZYG4M4Yb31
         tSvK78sKkcVdcgH1jmHHoAf6yqebWW+3rEfwNfgUx3po5BiDs6zZxv66vRWu+ksY2ktn
         bcJnOeefvH6uEkeELrdanAUAyB8vrB7khD92TBLFZd2uSP9gNB26rnsQjrBn8ZWvOPzd
         I2CA==
X-Forwarded-Encrypted: i=1; AL+hErGaLVz4IsPY+cNifEgbjCyrlGfYGKfhKrv8iQNBSiffhYo2N/YV3ss6GzTnVgJRFLuoiKnIt8n+T/rsocw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf+rdMYUWJWjxQRsHNse/zpXzay7JIelkqv+02eltEtGKsuFvU
	MCHElU63D2tAo7Efw4NTvKIvDMquk9sp29Hj8M1AyODOgw8wzfE01x4=
X-Gm-Gg: AZFdTZf/Cbw/GaLlv/ArrfM7KwXdKGhIk5HuJglJNAym0lD7q8A8dfdMe4WDkDVdzbe
	BL3xJA/Mlbl12Wg7uVR8HrvAAtK1W1vgfiSnmdgxadAf7Sq8rIB+gzBEr+PDLx8qJZesobRQkOE
	bOGjVv6d6gxe9+9cesgvet+8NkAFzjKNjpGUJrmmnvZ5KRvm7EUSZr3txeT8ee8DPOT6ZzY0XMD
	CTXIsgnz8eG4S7Mx6foaIXkBA2iWL+PlTaxj1LyYtA1mZxfI7kn4JwVB7aK0mpxbL3FVLCzrXPK
	h4veYyOL/uPcAs0+ZlHaIJFRfcafrrBOAn1H41gw6gkBbXpiMQdNga+CY86ie3mWRnNtFlOR7Ql
	xxVOvF9X4YnCwRLBe2yGtMOV+yvYPoi1V2fTf7ahpZaPv72uivh1ebuvitoQPASvb+pJoM5JOB4
	kF8Wsl4dctl3j5tq98s4v6RpTSftRIX+h+6CGbqivy3dhAUGs9V6e8/AeY86k3mFPtyK6/lk8F1
	IitzXiy9QWM/JPS+ey3bxPp6hWuLJ0Bbs9QOMzN5KEaUO4awktdMVZ95nWeK5/qFKWyDUFJ8LW1
	QfaSkONNZMIRnPSWPL16II7xHYFZvmC3k2a8WuXVcOHGtbUqtDqQbd/PAKPdYt8ebyFE+BQbUl4
	qX+mLwK7vTi4q
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr27770254eec.10.1798437630844;
        Sun, 27 Dec 2026 22:00:30 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm69904903c88.4.2026.12.27.22.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:00:30 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: willy@infradead.org,
	akpm@linux-foundation.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Date: Mon, 28 Dec 2026 15:00:24 +0900
Message-ID: <20261228060024.1838944-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212150802.177832-1-malhyuk97@gmail.com>
References: <20261212150802.177832-1-malhyuk97@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Matthew, Andrew,

Gentle ping on this one. xas_delete_node() is unchanged in mainline as
of a79543c10b20, it still calls xa_node_free() before clearing xa_head
or the parent slot.

If you would like something changed, or want me to resend it after the
merge window, please let me know.

Thanks,
JongHyuk
