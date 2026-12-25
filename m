Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218723;
	b=tN7jROlleQ/qUL8dW7/Y037WO4utXz3ud6wCZhkDoZ/adhxHTVZ8NnhE5D59l48OvkaW
	 HCv3BOEUSF6lVRprSy0Ko8au0UoX7HSPoKYZ9q0QZ+5OXD0DlxRtQCwG32R5NIciucdha
	 0ZNWpjSdd4K3wKM0cgl1sitmDpMRd9csIfDIeh+dOoDRcdN6d5LpSbbal6B0DJQu59STn
	 iGcEbnCBnHTpuxeNTYcSjhxyTfZ9+DaqUJGiBNXiWFDGWWkdMIpuHEzHQB6QUpQacxxij
	 1l0/RhMS3bfmBvfSnluj9E1D0av9f4RvG90v7z3N7glWT2qF3BpJNXL3n4xoQK6yraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
	b=LqyCxaOPAC6CF9grSQ7UwTZbUgq7Nseq5rExltXrh63g+MGa6DxPyeK/nvmaWaqLDJ5f
	 LrrqJYS5mF+Sgub1iQLeHbRAaR47Qlo5pXLn8xpRhoy4dmz8lv7K5Zi5LFEMsclFEtvuC
	 L3iTJY5FETSnkfa98ypjKaUgeEvnMtdDpFSYqwRTvd3++k3a+0ITJE7v6Wy5AQpbO28S6
	 93/5JNnheowKMYcLQDUPWViFk7NpYr2cpndzHxZ7JCUuYzUNDAZHmZMutvPBPgNfnu64l
	 W7FJqD/bBMWgrjwzGOrKQFMHEhT0i+ZVJNZO4VdQYLkZ7I0QyYeIJoDwphAqpKBd1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjleFqOY;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CD7606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjleFqOY
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-7414ab8735dso771986eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218722; x=1798823522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
        b=IjleFqOYI8WcQP1791hUtWdb6KeJsIeC0jd3Ijlaxv5CvCeKW0D+scLnT6/ZjKB6EL
         TT4QXzHfHbZQVrAmcXXf+35zQ8ras4JwzTlYthRUhF5335mS4vBZVcwQ3LeO5ox7GRtO
         nrQXSszlypC02wg/EHvvV4O8G5rlSu5EbDINaPrh6nAnsCpls/ckjXQCO8KUsN33QaUq
         YQWQ45v5uKnjdU5QGo+liK2T+d1FFFqxVKyZ9dP1ll8+XyNTUUeHn51WBOObSSEpPJQv
         2jntJorklF1aoGsNmEEQ6LaiEgjSEmXDAmIZMbqCrOb2P6U7nKlcYeTyGqozHy+sRev7
         8pVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218722; x=1798823522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
        b=k9LFYdnoMdXEAq95A0P8A2WpUWSD/ssM93yWb0HWLCi6y7q8Acwf+KICoGkrxEDaZx
         SseRYdEpoTQYheZIly/4gPplJ2nO0FeN4lSllV3VBNaMYiDcGZHWRBSzfsy7vXqiXTlW
         +LCoojJCyN4OrtfLBidAihhzGVdiafG2fluZ+LDGu6jV3yttjc+nL/Us8bvOB9XzZIRh
         n1fRiZd9ZN0aURefaOHfscn9eK9YJ5KgHn16t0xtXnRWnxfCGSENGhFSshglh5/ZXZiy
         g8uRp9p1wIrc3VGkyQynoHdrv2zL6xKwVgjduhkLsTMpSrsMhJlPTCOiPdFsHxyhuBlH
         oEFw==
X-Forwarded-Encrypted: i=1; AL+hErFxTBYfPRIXzRTeIgKu8x/+5ExTnhPgVFBzHTnezPTsh8bi/c2HXxxZq04BquSkYPlOaYMNhcuM7iw4Mjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOIsHtNpHndvpdl27NzSjgJZekco8BiIiduMuo2YB5++GIZCy
	qaSwAgL2HIW37/p902yu2kLFoKoRmKw92J8B6IkObD0Px19RVFOGrFkX
X-Gm-Gg: AZFdTZeR8Za+Zaiso8y+OOURGdLdyQ6HZFmHpM1ASMWbQjhPDUFWlbXKEwogFUY472t
	366hnN2ftNFRcL8agQtZC1E0VrJkRZxRK7oBtP3OONpt1hPxtl13B83DYRSKDjIYj1ixtPg8fTW
	M3tSh7YjtL9WK23H2IZU6uZ/wRsXdJ/xNrYYWmScVNtd7966qwEanEypqeI7zAma7Kbb9DA4YY5
	oySrbUILCcLOiHnpO0OIEVy/FRwb7V1PNarWfRwELI1ZajT6q3cON+iiS/3z8hP/2adDREJ5y44
	6jUXTZOMyybjpeVWWDaBXjLLEFIqPM5t0p9KzmxP5hD/8dENS30Cr6StrUU0DAn/yGFe9JboroD
	Sot4qA9sLMnn0xKgksE6Wa3FZyO5/bKLiSh40U4bgrCVZx5D9g+2TzrQs8MhM8DZ/DdvnmLsRlm
	klzSkse0jm1PxRRUKvYt/gWC5bYYtJMyqynmDHyYKoZmM8tJvFx+7FZ04hH9HVnomlShNACm8S5
	ZD2JVxCg6c25rH1GMobX/NmAEUWzqnb/gptAQyHVHghQwkyFWnYRASzumsGsSX4ECUOP19HzPNX
	bIYJZx8Ri2Y6gbhzTYPK2UuwrB+AkHib9fn7fAwJ79AGkOcAtNYlPEm3bgI3CviQLfPHscNZWpu
	0yyIyNlM=
X-Received: by 2002:a05:6820:1891:b0:72f:a9e0:bbd0 with SMTP id 006d021491bc7-73ac695fcc5mr9862612eaf.48.1798218721988;
        Fri, 25 Dec 2026 09:12:01 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm13816997fac.12.2026.12.25.09.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:12:01 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: disable the device if requesting regions fails
Date: Fri, 25 Dec 2026 11:10:36 -0600
Message-ID: <20261225171036.1132541-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.56.1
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

If requesting the device's memory regions fails, disable the
PCI device before returning to avoid leaving it enabled.

This also prevents cleanup from releasing regions that were
never successfully requested.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..b2c70d6c0b45 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -6946,6 +6946,7 @@ static int leapraid_enable_pcie(struct leapraid_adapter *adapter)
 	if (rc) {
 		dev_err(&adapter->pdev->dev,
 			"Failed to obtain PCI resources\n");
+		pci_disable_device(adapter->pdev);
 		return rc;
 	}
 
-- 
2.56.1

