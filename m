Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253388;
	b=Yr3eFEhjdbfnIUuUw7jhd+BYIzd2hUzO0r9t0lhrJs1+AAuTgrP24cEh3+FRq8wNEegX
	 +kghO0GHnjo73T6PztHoMpWdZVEAGsA/p/Q4r2FUB0/xw/zJiSV5PtxoMVAckA8EZn5Qc
	 6llbC2XJ6OWIjiqaYZ2GTz7xXEaHBJWrBgg7aaKj7Abzf4pX9eR2CiKbVga+Sk1XS9iW+
	 +qLaMG2HHbPbcbrTx+7Vwy2RMsLfYYPJQY1OySOZv+c7BsgC0H6FAbZFFkUJNzNqC2Avw
	 JFMR5lgSg/4YtTbXjnSk7PVEn5X/vYoi+3PiHbdl5DkEg4sxzii/OLhXbPtkSDOkr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
	b=fOWJPLo5ZJdOsJut7uzY2BfVfSGqFGd2M89njMldkmHVcdMbkovY0esSRT2xbBP+MIyb
	 MfCHU7qffLM6uKl24bj63LevbOLDhr/r+xparCBQv7Tj/9g2zeB095jEmSRe8maB/4CDi
	 taLL1J2dBh067HkVHx6PGI8ZA0MGXHHlWYNppxAACCiZ0t/n/mO1idBk8ti75YVZL7KF6
	 Z1vAbHZ57FhllktnU8ZcX10RBeZvSVfaBz0VaU7UtzTPDrLEPP9ss2mt6vqiX6ksvMo8i
	 LFhNmw/FXFGKaM9/hgyArAH+adSwuHYUGvkmv0mQAGxbClx1s6ranygh51cFoRn0EXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NFj/18YQ";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D02606A690
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D02606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFj/18YQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f020d0169eso16639815ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253377; x=1797858177; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=NFj/18YQCYv1iCSQrn3g+iuw3g7i/gFKdIcHL3Gi1CBJyFoJ65fG9ISGQf7F6GhCLf
         PQH2Yhy1j1er/vq80UGmOiEnBHYNSnhBpi3zRxMexyOGopwIfWYfwV/cIIKFrZHjOn4M
         QQDul5D+MmgJdQlRUVDAbasZfkEM3fj5lzZRX30X8AgDCY0hPh8Ii+uMf9zol/UcwVR9
         KW1MmPFhmLaH0BjC2gWReOS+GatzwBjjBsK25lg39KW+2eAazIiFNQIUq6LbRWoJL84i
         0Yr98X7561PO+eoj4mFuyfr4Y47SbZTYTAEy4c6u7NG/MhvVSrZ7VR3mc+41VoVuAht2
         u7dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253377; x=1797858177;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=hWUacH1QHnV11WJeNnLexUiw/fgFgRt2CzqYjhHISDNlJbJ8MXPwyfu88k+58/s4UX
         Efzyv8DmQlxGPJrIlk9UjQngtH/3dlUgsfwIIL3iOT02cT3xwIHt3k2kub6U+6KnsFKn
         BmAtgMxbJNDRr7IeR8GYPaSq6FiJstoY7ujjCOdm8Q2D7vH7KRVf9eNxBfAFW5r0cRSK
         KWOIPrMua3gNaIWqbnxlKNQ+CxU9w3WQOhhLFnlrtUpYxYuFMyjTN+Lly6jm4CjSBBPD
         NkgoDSalmjw1chBD/7eaksLw1SHd6Y79sHMEUd5bCQ/9EJSolQCoKq8+w9pbD0d+Avu7
         5/Kg==
X-Forwarded-Encrypted: i=1; AL+hErEp1as3pr1yJb5m+MmciEEgpOKFYotD7MJqbdAE2YuFeUFrNSS51OCVPQ4xUkmGW7sg7bjsvKnbsvgd1Mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaahrJrRCCT5M8KWbr5Ojo4Uv8VmixnHA8v3ySvOoFiiOuiJXk
	8uNVXcOLEqR/+tFCLjropxsB6jHKqFleQIAcA9cEb6/B3cHhdC3XAqQH
X-Gm-Gg: AZFdTZcGaXqvhFvobIaFreMzTDm+luUVkuCyUOt2boxJ4sjdoGrjTgTtJM7gUxu+Jb0
	5ZEaBwAQHbNzCGnfjfL1JBMvvw8fg10PZWtGuBs8mDdk0ttGUBdWbgIuI3LD6qiKBNG0U+L/T2K
	ZQh6g6ZCZPA9dqWZFuSfl7oc4nctNBj0jG1l4iQbalyiK0YJXG06Yt7BlSt1zx3c7kfC3Zon/YP
	cKhB50Ga0r/QVbzIt5DZGks1n/aw4hcA7XXk49NvtGcCdIXBbN3B6US69wh175VPEfZo38chQW7
	/HmfVa0ZGKQNGbAEe4TMePQ5gZnN1guf7r2ZqhKVzmbcvYmnav7luV0+dt4NbVtUOgJgJiQk4nM
	lE06siEM/50NPzYOz2L/FumOhqmP/CSzQTrW6NjozLrZa18aNjobTPcyv1xPZ1ZsnlrLVCexqrI
	w0lkKwl52U3G1QtNdAvjmdrXkGS2qmuYIFLbRSawUvzeK9lu0rCSC3e4xJxHzufNMW2DZDidAge
	cOLYPk6zPX4XEG4+XXlhH52NFokPhuvRk4xP6vkJWWqJArVrtN7onTLKPnaAumtTLtwv9QgD8eS
	fmA3Z+OCzX88opjQ6f0dX5mZmKs=
X-Received: by 2002:a17:903:3da6:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f4a92da396mr38187265ad.38.1797253376479;
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/6] scsi: ufs: exynos: Fix ExynosAutoV9 link setup and
 clock gating
Date: Mon, 14 Dec 2026 22:02:45 +0900
Message-Id: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPXoH2sC/yXMMQ6DMAxA0asgz7XkBIREr1J1CGDAHZIqThAIc
 XdCO77h/wOUo7DCszog8ioqwReYRwXD4vzMKGMxWLKtsaZB3nYf1OUU1g7zpLgETUi1Y6oNNZY
 6KO038iTb7/t6/625//CQ7hmc5wUqobJ5eQAAAA==
X-Change-ID: 20261214-exynosautov9-ufs-host-03ae03104209
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

On ExynosAutoV9, five local DME writes fail during boot. The first
link startup also skips PCS programming because the driver has yet
to read the lane counts. At shutdown, accessing HCI_CLKSTOP_CTRL
after the core clock stops can hang the system.

Program the UniPro clock period over APB and skip the unsupported
RX sync mask sequence. Read the lane counts before PCS setup and
use the standard RX selectors. Gate and ungate the internal HCI
clocks while the core clock is running.

Track PHY initialization and power references separately in the
Exynos host driver. Serialize reference changes during suspend and
link recovery, and protect the PCS override across all lanes.

---
Chanho Park (6):
      scsi: ufs: exynos: Program the Auto v9 UniPro clock period via APB
      scsi: ufs: exynos: Read lane counts before Auto v9 PCS setup
      scsi: ufs: exynos: Skip RX sync mask programming on Auto v9
      scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
      scsi: ufs: exynos: Track the PHY references held by each host
      scsi: ufs: exynos: Fix Auto v9 PCS lane programming

 drivers/ufs/host/ufs-exynos.c | 285 ++++++++++++++++++++++++++++++------------
 drivers/ufs/host/ufs-exynos.h |   8 ++
 2 files changed, 212 insertions(+), 81 deletions(-)
---
base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
change-id: 20261214-exynosautov9-ufs-host-03ae03104209

Best regards,
--  
Chanho Park <parkch98@gmail.com>

