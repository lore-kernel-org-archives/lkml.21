Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458107;
	b=Xta3pLAwo2bA/W1D7E497R05vLhm5OZS2fNacf53xtInZMPS2lYpBSIr7DM51yYoQtsq
	 QwE6Zur01RuH+lepWPah++jTRFebSKVoNGcJ6Kr2cbCSw6ziNt1blTUwiYu8heeGXDWMu
	 UFSe7bTWAx/tqCMd9jEtaPFmlCdZooeY0sKHA3XSFJ9wLZWcUgRPvHUokdhJAh/Zocb8E
	 wcM6JPJ/guUeCTnPYvYraEoK5GxZPpURCUJuuSfPdLY5BdKsQNHyIz96axCSbEzDA6PVD
	 rIKKC7PI88chQVQ1Y6TVFUdGj60Wm1y4H9lUEcsOQ10TAH2GJv2BdDLDE5ACCjdckdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
	b=OTCsMjTkT8K9335jMhl9E4E8voa6zqCAo3GYeUPHHoQrmhNH22X4QrCkQGxg3AXam5w0
	 b+etV5aXO7EaMjVdQViCVAayT0g2Xt1N2q4fQPOV2FJmSxWf14VANAbxVRjEd1+heouX/
	 SloY+FqTzgmT5LvvfnkExlQJPqhe3fMRWHGsHptVVsKvpSk/sCA4rmkJvLawYrfr3Gnzz
	 oU6lkol/AcszftykGpY1VgNtY0l58Hm/9exR/AibVlu08dixAztBZ1BUIbmNaKtzbAXPk
	 Ev4Uf4nnpzzU1bpIJejTyoZakeoDKmONfugWtgzPDnhimiStVCPP3R4q/X/Y/4v9BkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/zlddhc";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5E9606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/zlddhc
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so5636679c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458106; x=1799062906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
        b=q/zlddhcHYaHzOiTu40W+Wx9qYX/05uy+QbjvLysc+bXcKa/pyZbJ2STFs85/z7FuT
         gUWoBF9P9mfPqksHUW3qIRoQZVcecErWeg3uu34vFOKz9/vixzKYC9f2zmUtGM+oc+z2
         S3Q7t1LlmbB4mQYZhGxTzhK5eMcrScZHoISLV7tLkhqkAaf++WBKlM8Ew7DWhCbBJOBl
         pJqiD8KxPFzVKr/EN1lBU6lNYx8u1O/hbHbE9o4kTHXUZAbze5+1SF8uXuhNZFmHJbS/
         OU9aFO7jpEQ2psMISh7D+LyYbm+Ydu/zcPOz9Rd9AekTFsG6Cdg5IK+wRuvPUMQjRrYm
         uvfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458106; x=1799062906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
        b=YDdhJsxQNDYWo0h5F81ceD0raINVNNsQZMo/sxsll2fSYwE5CiIk5G/5fKl2IZ7LEV
         ErxO06K+/+Pc4aQCSUuhhr+g+zl7B8rlOOFZnkuQSXQ26a/d0VnAyTyAN18NdNGG6leG
         XpQYzGiCLx5zTUaONPcvetOETJm16DNi6rlF5SykmVf+Qws93frC5tdTkYn8xd5oWce/
         UpJNP4wZbsnmGftf1RBOCNrK7G8YjsOyGfDAGVSzl8K7MVjYg8vWzThPMBsMp0Lqg7wS
         JyGAq9L8C80E3170y6P/Cz+PZGXa7EMZE/DATtMNHO5O1VFp+FuPnasap2awdlPeC5RF
         1iQQ==
X-Forwarded-Encrypted: i=1; AL+hErFwel3bR4F+GjjYLeZ2jnbrLx+AdM+zMXhoTR6qP1PjEUweidpr9e0m7V61KdDq8TqBmkan1LbtFyCBBR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP2tX6Szwbw9ZEphl3QhRdJgUPANSiZc5lxA+yu/mfEJZX+5dM
	AIIh35tCPav9ugnLQQmDoR6TDEYO1ZpodhaZ8nrnzs+zjGtDLKl0RVR2
X-Gm-Gg: AZFdTZcTxO+bJPMGNZ6S0x2P3SpquKjqpXY0dEYGvdoJIRKWL1juQS0+heQMvnxndtw
	ylr2zVrlPsYetgRP/sN63JvMWConiQPYlUsCx8IemC3sB2JjrqIrZXBYk08Dqjrh0wH2PC3kqZ6
	3UOz7N8i3/eXZ00C/O3RSlcgMzn2kk80gWNok6Q+78LBlACXxeQqz/OWanN3LskgR3bP4zMZQqh
	Q40CWhJf+zQtGhiinRqM9vaV2GsU5vbU8cx6vZqOiUXwPfeu8++jym+NZ1/HmcjrVSzBkLaiJiQ
	LG8jLmUKIn/NQC333G3uIHtwJiXe2/I5+EOAFGND07DmKWT8yKPo1RgCoyomgccu1yeJXGKPj+a
	gOwBDmqXUGf1xkpro9zd53Y3beQElY4IvUjqLAQgPRnOX1MuOQaSqVzBjQCofQreLtqUlW/lFwR
	U7Qg077nZ5Zt/nhTaj+u6RFgWwX5kRLjZgJnNBoUt9ri+FXVZPoqbceEYzDYmhDK/RfyUpFoPnW
	34xGKVQ9YZXr/4mhFDkiB2bskU85fma6kUHy6M8tuyfNdVILj5J999CtpE//RwLFlJg7D0ijv33
	JRrG4WdTTBXtvtcxXyH7JGnm90vUZzyRmpl9kixzmWU49Q2vqPwJyYzecEjGxmCjuLyZOZEc78i
	vFOLw5NEBaHCFyiu61fUNkEI63WI+wGt9Eo9+rcyZUo8PlJeT/QrEBWc3+OvKZV0tfsg9K/m68i
	Ow
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1c9b6883f1amr18600547c88.14.1798458105824;
        Mon, 28 Dec 2026 03:41:45 -0800 (PST)
Received: from akhil ([59.98.25.88])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm94277752c88.11.2026.12.28.03.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:41:45 -0800 (PST)
From: Akhil Arul <akhilarul324@gmail.com>
To: ulfh@kernel.org
Cc: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mmc: alcor: add AU6625 quirks for DMA, UHS and the clock edge
Date: Mon, 28 Dec 2026 17:11:40 +0530
Message-ID: <20261228114140.291086-1-akhilarul324@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261216110458.234251-1-akhilarul324@gmail.com>
References: <20261216110458.234251-1-akhilarul324@gmail.com>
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

Hi Ulf,

A second machine has now been tested. Someone who found my out-of-tree
version of this fix reported it working on an HP Pavilion Gaming
15-dk0xxx, AU6625 with subsystem 103c:85fb (mine is 103c:8742), on
Ubuntu 24.04 with a 6.8 kernel.

The stock driver showed the same symptoms there: "can't disable ASPM;
OS doesn't have ASPM control", then "Timeout waiting for hardware
interrupt" and no mmcblk device. With these quirks applied to the 6.8
sources, plus my local workaround that clears ASPM on the link, an 8 GB
SDHC card was detected as high speed in about a second and its vfat
partition mounted, with no timeouts or CRC errors. They have not
measured throughput or tested hot-unplug.

Their report is public here:
https://gist.github.com/A-Akhil/4524b702782edbf6dcbf8edf1c43e8d3

Thanks,
Akhil Arul
