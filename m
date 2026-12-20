Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753303;
	b=fgvq+qq7IqtxA5hGbwFstQjoyEE8H6CS41zhedpqF2x4qe73VL1XKuPtsWIhMFXt4Ybp
	 geFCBjrCRt1JNUTqaAC4Rnt6Yi+09vc2vkkbskg6+BlUcgUwiN2G13U76th1bqwNsUm1K
	 NPrhPbSendd4wYAk8TC1twLGcpW19CZoW3Wf5B2ZYg9X01LnN9wp3tsASSDClonxat3Kg
	 skxSRgBv6VDYbbVBnkj7T9gS3lOnonihKntG9p0GVhyallLms/vzwGh63DZLKU9Pafb4J
	 Hrs8XC9ylrOJlAcXc9U5S830MYi/g9cPdWExxlT2mw2oWWMwdGL8E9v6BkuZInSnqaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
	b=K/3eD4KOBG8htGPegrKtT8NwIiRwyTJBLrKQh62sD9NOcgYan07vD4qGoTPS7HQgx762
	 ywwcejv7CgEmUkhQqG+2azTRdRXlI3ixQ8ROTin3Eoz5EYqem1yOuGRzOLbc/IJ6uZ8Pm
	 l5YUJHk3UmnbOKtdRnUeXPa2NF4lEPySumgexhlhG9+MS7EbuzMMXr+Ic5VyppTSZRHM2
	 xFkBMEicZM1Cgf44mJjNehKo8im9i9u7kvRPcya5fV0LkreI+I16qs2XSWFYJLM1EzaPA
	 0d90LTqocBfzgEzQc4hcw6kZNjHA5p3oNiM6RFRlXxu1SNkEm8EJcIclrGwLaV5Fbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63BB606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1603261f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753301; x=1798358101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=DOYHMn4W+QuRIW9geK29+wttkMt+y86V18NqwoZOPoQ8XufQCXTuYPiyuVWV6ZWhxU
         32P/dxmRM0lVfRD975Wz0Dz9amMSe4IiIcUgTrzGvjaaH0uJlQ+G5VO7LjZTa9lr3XJS
         9Ksr6/1ia1wFcD+ztlbJHNNySgKYCNgXRs6rKXw7TjbEOEqg4HM84NBUGvNPv6+6WvwU
         2QK132CObQs0M1M6bTvifhZ1V91uMlrcT078KI0Rmdj8lUIUaLdEom8P21R+oEkE9LOm
         9e+FykovRNFozwEyE2kxZixeFGCBi+OYys9def9vTP31ukCqI0jDClQLAEPMNCosIAe4
         4idg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753301; x=1798358101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=fuIIZOb/9C3Hbomia3CUA8k5V3FNF/Hwv2PKtoviikRRmiQ457pUQr/ZrV8Xk2xze+
         MBKhx/g0xNi714kf2uFVqXF9zuoEy5ellgkjBmltv+pUmKxUxbDLnZ1p3r2zZTmpFqAi
         hUF4xRUbxn/41wZMcocXV484/c6gZOxCvJeB7Ph0ZQ80LFhjIGI3H2YbbcmhJlrNk4Ur
         qZ6e/DZvPEazcQR0EWr8eDEAgo/E6+IgRx4w5xgpLQSwjcrG1MdG7DSJ1OxG2AY6Eaot
         XkRoiEcqq5VeHdnh3wHF61MMFOSnId+ww7jbgNLmmQkf4Vnw4GpwO+dRtbLmqQWIanhI
         kfFg==
X-Forwarded-Encrypted: i=1; AL+hErEi1gcohTubdvgm4mMfM16X6FBBIB/7c5E/SGJShPMoPcWxl8YkVJhc7VixZFX12afhYBAjUfpqokYdEYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwy3FpcZH/5CLsrIPtAeJM9WZzqPxgvVZ6FA7fkPhTCV37inVE
	0r4S3oxgv+5PCAzQtMl9PpWCPKjfEA1Wbnp9X4bXTsd+lQPEiqlceVLC
X-Gm-Gg: AZFdTZftyK40gUqlsriwUtM46bCoyj3WlrlsJHgr6/6zowZAQpDPw+cteb44PUONmM+
	zf7lugqDUJVdteIWLDM8rj7ymJZ8cMjCbtxtxcqNrG6eSES7sqmiybh+4+H07Ufzx2PrejYUpma
	qkAQHGFgcf1lEM5YTapq2q1tTF6GGPT3Q97H6MzJNNTZaQBut+7iB343VOykSZWFaZYFb3Fh/a4
	yVc4PzUvGez09uzG5JesRxCL7jjrGcmKoj2NGfvK6tKXV49GRf6UKojH+A4y2XNpJKWWnpoFogr
	doCnJaf1kdMwO+8TFYXP6feYT0S/IAH82qEC3wFTQICySpwVT8tDJDWAXWmlK/ADb4zCHkoX1Tj
	RKvmEFUfopIXln0k9dr6FMMJOiKvLmg1rR4uqA2OPL86esx9Uef2a6PFT+pTSQrOV5byahg1sAX
	SGVbgn01hD41HqeRFSP8KuhvDfQMvneLFBWJ2ShTtCT1olQ8pDkyV3Vauf50ep/hmOyXTOwgkFC
	X0sRolK33HMzmpmhtPDmd70ZbJFuwyF4u7HudAuF1C7aU1oin/xpx5fSVaSIs99hBDTsJcg60Ar
	0KvLofzkd/UGrtTzolpQtPIZtvO/8dVxVzuke+DOOP/68+GeSXToL95Ru7ZQgxwjBQMKcWMvymU
	k5FmYL0FRV5Qvzx0f98gbUMbmI1aspCsUEqXSEWpd5gj/VIPUQ9UELhKRMQmTbQ==
X-Received: by 2002:a05:6000:25ca:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4eee38b520cmr5876677f8f.47.1797753300759;
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/2] nvme-pci: two hibernation fixes
Date: Sun, 20 Dec 2026 07:54:33 +0000
Message-ID: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Found while making hibernation work on a Surface Pro 11 (X1E80100, WD
SN740, DRAM-less).

- 1: do not request a normal shutdown in the boot kernel before the
  jump to the image. Here it was followed by a platform reset in 16 of
  69 restores; 0 of 73 without the shutdown.
- 2: free the host memory buffer on freeze/poweroff instead of
  re-enabling a stale one with Memory Return after restore. Found by
  reading; no failure reproduced.

Patch 1 makes the drive count one unsafe shutdown per restore, and the
cause of the reset is not understood; details in its notes.

Tested on a 7.3.9 based kernel. Builds with W=1 on next-20261218.

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (2):
  nvme-pci: do not shut the controller down before a hibernation restore
  nvme-pci: free the host memory buffer on hibernation

 drivers/nvme/host/pci.c | 49 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

-- 
2.43.0

