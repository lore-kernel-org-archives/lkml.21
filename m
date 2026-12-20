Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753315;
	b=F5lvC6rPpzBJiAZkwZA9iQGELEuMLK2vwuxcTlNipmSxNOYDGKRdxOpqysuZlQb+hmRm
	 FVqlSm3V1LkbbwOUJ7JYR0qVRIruaODTUHsrDic+fhB93lR40gB677xEyPXSUyzE64WZL
	 mEIA4wGyn8uhw83/h1G77gBoDAbPujXS18/B+Ld+MkT6JBIlRIDZBPrqKrfLj7BU+eKcX
	 qMRVA8xZjOvZLKNweNrpEIWgx4buhCPjwqKij1QyKXFhHjnmwLyBlwUiZPzlfU+wDC8GV
	 9z3TLAjlXZjIPdOUDyZXmE8jIOlIizQ2hJVzaHVfwh6J0HL6tqzBAQ+Ph9Q3NNze9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
	b=v/wCj11pwJ/uQykqPKHPtHx5t61BJF8XYC7wUvHa1d7DKXm0mPMXtmhczQ+JnHcBjSbg
	 9nBEiG0Dni74XudA+sl7yqbl/rzrS7qw4A6z3qqD2g+bBAH1TNiDu1Q8YrVY/oFXf2DBf
	 E6dDd2icmdw1elNkxvH7gTWCzat9M32m47c9wvqE+YQftv24ZpDPqYArU/UBlVCRuINyh
	 raFSvTJTmpydY6L4V+UwaOMoYY5Ofo9ZDC9whcrnp7V798yPT/2A/ftekjBvn5M4gpXHC
	 tsBzvM9QjeKBo6yTKis+h4uHI0djsqYGYcco/+ShUMx9k+pCLGTysfwBejD6D2t24Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E37606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so253467f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753313; x=1798358113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=T5DdJfvgbw0u0tYqLvxyaAR67ek3A2lhI3xfSTpX9ESfPSbrL2aF1vTNvEDA2nZKYg
         OVRXK/CipVIPkXmrok1nLXSfBkSslsyeEWlVvrEF0Wewst6l5oDrbpVQEN2PmwZAEgT6
         CwUZ4QZqa0DSYtuBcYxMs3DYKyVyc7T0Z10QVTONJQMimP7FvkwB4okyCn0hqsHKj6sM
         NTDWB1KQ5OT6kwnFN6LOfvW32w3NVK12hB3T9fBA3H5USNz5wZgSbNImvD7zIpQbbpq0
         xr3B7bnJ2UUR34z83E/dp4X2kDrYB0YpThx7o7NHfYGoD1+IHruqsz63d6oq+x0ouUNp
         lUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753313; x=1798358113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=q3VbLsoC6eqPEbQ1YEuypFjqaoHu2CSIQKwC3VMojFDxVfQhzS8wRV6dpdydjla9Sd
         7OW+Sl/x1W6ai7feVcnovN0Sb1J3rHvVPHRFZEuuiXyVabQbqM/JfVEGu0lTEG1DjDrw
         88O3+N1aMi9UTVCjACU9L2gGZAUHGphf2KufRPNp3f4YfStRK9K7+XdBv/9TDk0kHpja
         tf56S0BPDCy9qUpivoZ9tPyi/ysGX5Mn3cQsCavszG3Rg+zuWu6g06jJSa90Tg1RGhkK
         2T5e53vmWIew93SaV5o8N1U2jueJ3mVktG1Wnzjhy2q0isZuYEs3eXqn3U79luyotok9
         xPpA==
X-Forwarded-Encrypted: i=1; AL+hErG1q081WUp+55ZHj925xySW0QN1W5gEtOZBM+0JJJZ3zHmolS8nGnN+OKfyFQ/vf9q4mv4afDigHMCGg20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTF4+470gdvPfdR3oOQ3mPlx53HAeo9r208zY2dZ79qHilo70B
	xgEa+qJwyu1u/h0RFOVB87hk3uGMSLE2jmc4mWmJtZKdz2rqWQNtQ4/B
X-Gm-Gg: AZFdTZeN0k3W+M+IcL5rEcNsPpeFBF18HnOQlnflH0SY7Jxqrwc7o0cd3SP8spYkUAo
	J04ADFoqCWKG/hOhimEf80qSkdIta5RkCuHtFf+2dDVT89ewgdwK4Nc6tFrg8k9SvBNn5vK2koH
	OHlmWneRdzGRF2XLb9tLxseso0Ny8V6CgosSldu2oXmk0S1ROH3KLvr7WvGFM8Q4RiZ32cLR6Tq
	L53GCcWQbCeHMu6g5jDUHD2RY/fhxStzgiPh5kxFXPg6ZGccDqKRQaWZE2efczmCsw6cI5zE+Yp
	mJ6y13DJWIw1hJj10pDNW5+ELvEfFN+wc+RdD+mY5EMyve/+QBU3CuBwuRe1URIQ3hX1yo9+/z9
	KM6niqfhjh4E2TwIetG1tlS57LKkV48Ntu0JOpzG3YxyJlQUSoB8g9ORMZdzQAvyS7VxbH/E9Cv
	WmxIyVClIyGfiQU0VWT6gAIStc8XrzTl7B/5RQ/K5TAgVnlIFRY8XGFU9halkIKXXrohKKD2gtl
	dNR/ni2U5b0fViYmA7DpNpZvYTFH+Ptc4r+05/2SXJiIE5KkTU9frGzr/PjjkFYul21+P/dmvxB
	UrWwu6cX8eh7AfvhNpC90CWMjx2wWxtbAame4dZX+5UsEQMTiBxEoq6CY3BW13DY88QDJoX9cDr
	R0URjaDiBXKH4bz8i7RfR0QeVBW9TZ8KU+shL8So0hXBX/ryitE/nUq7JhSNNxh0=
X-Received: by 2002:a5d:5c89:0:b0:4ee:8d91:c6ed with SMTP id ffacd0b85a97d-4eee3f6db24mr6121858f8f.55.1797753312524;
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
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
Subject: [PATCH 2/2] nvme-pci: free the host memory buffer on hibernation
Date: Sun, 20 Dec 2026 07:54:35 +0000
Message-ID: <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Disable the buffer and free it in nvme_simple_suspend(). A new one is
allocated on thaw and restore and enabled without Memory Return.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested on a Surface Pro 11 (X1E80100, WD SN740, DRAM-less, 64 MiB
    HMB), carried on 7.3.x based kernels since 2026-11-23, about 220
    hibernation cycles: a new buffer is allocated after every thaw and
    restore, btrfs device stats and SMART media_errors are 0.
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 8279412cdbd5..7c90f792f2b3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4316,6 +4316,16 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
+	/*
+	 * Give the host memory buffer back and free it. Otherwise it is saved
+	 * in the hibernation image and nvme_setup_host_mem() re-enables it
+	 * after restore with NVME_HOST_MEM_RETURN, although its contents are
+	 * those of snapshot time and the controller has used it, and the boot
+	 * kernel's buffer, since then.
+	 */
+	if (ndev->hmb && !nvme_set_host_mem(ndev, 0))
+		nvme_free_host_mem(ndev);
+
 	/*
 	 * Before a restore the controller is handed over to the image kernel
 	 * within milliseconds and nothing is mounted: disable it, but do not
-- 
2.43.0

