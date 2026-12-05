Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453624;
	b=zSAcmNqR7uhTXZTRqJFHv0tIjeIq85VUYNXZiFLZTBKztsktRg/qL55OfB5G13RzaSGF
	 Pg32vin5TIrJJP+sCb9OLnYc7qO7NBlsyWLzho4nnF9gqf3wPdId0l3DoiZOD3enKcvgQ
	 iBccXa0LZTjAN3wlHE5NAozfpHwQmtmkA2O1hiG0+xqwzoE0gAaBn5y3Fq0EQ1poPlDFt
	 QAh+gteZ0+5tbhWQ7ciB7FTy+bZENbSS0T3U5waCmE2Bu9357ZISUbtLtkh2wI+mJMNYj
	 wT47/FfIGU2spEE9VDBK6ush3xa8+gVawzukTb0eKp8Y8JXT1UY5bLH5mZiDbUHCq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
	b=oV08BOV27W2D8024wHgEhNPTgyKDq+KTdWx8fJHhtdofVbMQKms2bWh/xrJkRAP+UfQV
	 koVHlOlj0w21gGJ+PFibjn2oYWH2ZNEzpO8zDUOzZBtiDAn22G7K3CKdDOcLybnpHTQRy
	 Q++G/qBN7eS9h9+K6N1886a2Yhkm83/Q6rIFYBeT81C8+IOhGshN6oZ2iP2q4Zj+PJG7E
	 nyejo7pDTkCHtUfXgRPIwYVEJpPKJ/wnHhGi1ozDSlBUNXJYhFXjZgA6krDnHdTRkw6Jx
	 iVrP6AnYmgi86DwNhDkdEUNjKE3nKlG8wBvkjK9w94Mts1stn19pncBvOnzI1xf1dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDSfE/Zn";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2F2606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDSfE/Zn
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4d02cee5554so638225fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453622; x=1797058422; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=WDSfE/ZnJ+eAj6JCvP+6ruVNdD/8IAMa5+887oxC2wWcN+MalgYcPBVwUdVlIcWqJm
         dkJpE505JDVx2VzNWPWcyFMFyQuaagHAPs4VsOiHjGlqkTwPBml1OuGrT2JjhpUYAtNm
         pjPijiFY+m2C2W/3i82qCUdhIzY6edznM0bvHKtAe39nn0IOvdPvhYhizqqFVh2M49q7
         CCwYZvPNYlWlNKhOZKDusE5NddipiliVonk/EWqqP2fQ5Y5cMVLQnkDwfuPMQPkTgaqN
         rLAZnpn4sUmdZuQzxv24AE/y+W0FlynZ+F3GJhmGRVbc5dtnOk/EysMGzMl4PlZAmd4k
         D4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453622; x=1797058422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=nikne1sP68hyiZLHyC0DDVGd/l1tmbxIuuWOaLo8jGA8f6zSHW3pn/p3FpEoCS4lWY
         jqSwLotO2UzYEDMvunB/iZ/PIGN9E/cfoX+DHyNTSec2kF7/mj1PV4qvQmL5pcXafkid
         xtVezQCz2BgocZV+l0ScrZrhZZVjLsd8QmL0D1phw+4pX0Z2429oOKyzZ67dQ0XRMzN7
         pwEpkxopl0Wgnt/wViIziHSRFAL4FI56/VebqhUIuYA8mzlPy2Vr7CvNZqX+S28EXi7J
         yXpIwwENFaerQbxNQyuysk+inqVOprYw3zUBYoZHTLWqDeAmcIqqQHBbcbclNRjAxgc0
         XFnA==
X-Forwarded-Encrypted: i=1; AL+hErGXTzWt8q1BZ8vdKkXJ5N31TwkwKvUwb0Rh+FX/Sc6M+WTr8bTgTAPBON1YUSL8lkoeDBA21ircADEYbd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yI3qUsOM1VQgbLmg1OtdV9b2kquWMJk0qaVn++4YvQTggTOG5
	wNGdIQX41BUSoBwJEheg8Qkah0zQvQwZrhyqwxI6S5WFvaOmbeaqNWxT
X-Gm-Gg: AZFdTZelR+1bpb1kfUZym7MJmjiKVIaJcqjoTwR/Ky8ENO8ePCW0APadqMa34dibloH
	IIPdrl1VTOHKAZVUzyG9jM4qECXialfBqHoW7X0c+kZoVcHmdE9K37qXi8YEcBvZzQ5tE3UPby0
	4dZs61k3k7Rof5wstYZxHpOdeDK5TAOT2iQFygc9Gm7tCiTEN/m2iM9AsGOkqfwJZOcNYNMHm3+
	BFBM8SR7Q2psusR9FTp58g+AR5sgodFYoEutF6bWXROclalG5vSEWbUKOIRRWcoyw+/tyVa26yq
	L66PFH2bRlKs3PodYfBut+xTi/5UfkgEV41E6832d5xaURzlkw3SMtHes4P5timXTJNWkWxcAsr
	VKqvQCnsP19aWtBprJLCL/kKFZPvP1lee+JzzY71ZzPkRTUZxW8WVmOMXvWWp1FOHMHAU+23gBI
	WnF53ZkoWbN2PiV/frpe93LxVqv+4xSlh7hVWbis3xvY4sbQvxZfBgGXmFpsKwmvyMBEFc5vPWk
	AxHXJZ/aR3xoNaAOiiM5hNzIHXFLuqXXB5GUJd7z0Z5yP183gRIK1xatcmF+mRvrZ1Gjxyv1Def
	lKn41Me4uZ3EQSyNO2ZoQQqFhX1Hc0ThxdMO4HgpZ9Y21gFw0Q0h1qmrRDvwrn//a5zjcMvZcV7
	yhEgH0CAzipSvyE+BO+Qf2dqthnlokYeywBFikgT/nm2ui3h/2eKFCujCFhL9Xa4tVpl9wqCsXe
	LqYbZPnDVtMlNs8QhNqdekmGrkdvJ/DOv8VTOJquOsacrPtS3Zb5tN0Lw=
X-Received: by 2002:a05:6871:73a0:b0:48f:e0f6:c45d with SMTP id 586e51a60fabf-4e3d72daca8mr3489427fac.43.1796453622621;
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
Date: Fri, 04 Dec 2026 23:53:32 -0700
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAxEr1J5jUUSIpC4CmKRj0uNVAclaVWp6
 t1JYOHF88y8HQplpgL3YYdMKxdO0kCfBgiTkxchx8ZglLlqoyyWxc9cMQmJk4gpeRx5o4KrRq2
 iv9hbGK0P0AyfTL+sCR7PP7f5m0Ltyt7wrhD67CRM/TXXeO4ntFU4ji8mXPM4ngAAAA==
X-Change-ID: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A spare-only read that ends partway through its last page can copy more
bytes than requested. Separately, OneNAND uses low bits of the main
data address to select spare bytes, so a read or write can start at the
wrong position within the spare area.

Limit the last read to the bytes still requested. Take the spare
offset from the OOB request and have the bad-block marker writer pass
its offset there as well.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (2):
      mtd: onenand: limit the last spare-area read to the remaining bytes
      mtd: onenand: take the spare-area column from the OOB request

 drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------------------
 1 file changed, 40 insertions(+), 90 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

