Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466671;
	b=htXkQVkGtnE5QG0KFlDtj1uhScgl+jEOsEBxNMC175lbvdbCPNwK+i6fYsUF78awRPwx
	 Gj5b8nlaC274GgLWNkZ51CfwFARYcwOkb91FDV0F5FQ3lSiyCUAczEbA+meQWATa97g8J
	 njzmcF+FlqZjLLjKX/GfsmkkApDTeFqLW60fo+pfsoQDcKkgIY4gTld2RPQ52H2IkMIaE
	 sbAW91bG/M5rB2/paQCTVAIJrB6qSJarXLtOABH12V0aWGsD+iwHdoGlGqvft1E3adpQa
	 x2S0ABQsyueDQAAl+RaW+dZ9aC8ElfKCXtYsr/oAQ0hayZ+tmZ6rrZaZBwwQwd3yDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
	b=D7B/oBsB/EqzrgWzBZmtP8BaChFe3aVfi1vPfsrJK9cgN26j6+jmdgH67vsIDJ7WjMpb
	 RlpLCrvhtt1qVLST9dHyoy6bs5pUb8f5l3m3TXySU6SrH2Q7CPV1zMFTzj96DxsXslES4
	 gH9unFePHzgaNmm6VAG5SxOUpLqxx5ZWMJ9x89EiYjM3iscqkJFg3N9mRdeTv9caH7tId
	 WaivbhgRCdxJsVDqAl1PBRug/z2+b83sQM2GunNy9NK9GGeVmRxeCBusDqzW16hspEe+i
	 PF3p8Z2lH55VYzb8I+2HNebj/VXeUjIfX49VMugFmwkPutiO++6glpodlPAsTgGsniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maQsn9zR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCE160A263F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCE160A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maQsn9zR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so91428f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466669; x=1798071469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=maQsn9zR5fgN9zJ+xCxdPX5+BrDot7omlN4gZYCRnuskVaZoE9ECvPrGc9jRFwdbPT
         4a8VyPFGAc+ft0uLKBbNfnGani+kfKC+YK+rmp+ERj4FMZskntnJvk8jWKnkyTMOtptx
         gQ1Q+q1BctM56fuTSNTZ3ApcfT0eXZVIR24gCLy/tjLIIVC1HFsOX8mBRCVjfQjpUjaq
         jIOxleIiQjRmW11VJDNdguyn3ToHvExtu+7uWkYJLbsQKE/kxf6saalLcHTisYUyUF1d
         +eD0DNTLu5ErCVXMK30g2pJwJD2yND4ZEPul1pYh3opvOEcxPNu0TuI/+BgeIdv0m/p+
         ZGSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466669; x=1798071469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=BISnNFW7+legSv2FcfPJhditZtD/RliV6DSZgebVMkGmhhfDZwMO5BcSAmWuUOzst9
         tdjWY3mxgpgH0NGrfmmWmeMPYz6PEg0bWBJ4AirD0k9mDhYcrC7CTRKuRRcFouIX1XpW
         1E1ZbQshu7EiIIfyBL1BoMRJ46UGCo/poKHPINiMpmNbS+29UGE3SZLv5j4/GZTZS6yD
         lpgkckQP+lw6yArnRNjxgMPfEgzK/wVZwJ9rCcHeK+dti8Id0JXF6VINgGEAAhE0iqYd
         4yPi8MsfUML4477MbLP7rCf7t/XncJ1EHQmuE5PGTi8QwjdaxHrFk+pIIqtyKsWmU3UI
         NBOg==
X-Gm-Message-State: AB4q+uH38fbHtGtAf1oi792gU7n0tFI8EWdFPuSfHmqJDHMwwcfT1IZB
	/tD8DsTUdglALFaqR8BSVqf+ekAg/3p2fs2s/l61ftgeHUE7kC8J6KnuaXO3wrPi
X-Gm-Gg: AZFdTZcnztwKa0gMgxmNDDzHDFivPTttJXTgQnX69O4yrk5HWCyCR9KOZFUd2cmb+6M
	EkBi1U1BYPJWv9LoUqkxk67rg3OmFKM33IFhm2sciS7FtP0Zi5jvSuFz/JPVLfjiS5qELfSF8Z8
	IL7zR5oCT7s+sgeXnqr41Y6IbgwfQsYHwuaM8iVJdrrLUcPLfDCF3PWtG2duu9Hts84sOp0Sp03
	FnpIDAh7qgPO8ft5KkEmiRiSqFsp6t2K4GNImhrxxYNYmfwc4CkoK2ObH0t5AVjkZc9iaH2EUiO
	iVlv20xmUVoJDynnEEuNHGEw/BE32LyPsz9Uzz5VTYkMDxqsmWq52Vgq2MJz+UcQp69gkw6lsDz
	+AGiXEc8+vFIWdeyag3gxebxIQInS11jvXA9X/bxAzVA4gt3E3+nEFOX5wh4nBvhOEvgQt9D73G
	DbjujzkT3xiv0DuH5jv3IptpBNRG0MIU+gYyWR4v3RFw1fNMIXTf+ck20muZJS/mGWGE4vC7X3i
	sSQZqEHCe1lpaRN38/5yj2HFzO+Qt4XnORMlj7MNh0Z+2G3OLAyv/ZjfuEJjJSJEsO0l4p5ai5l
	AJG+wHHIsrcXwHQ9DASKL2Gix0Fvzl/VBGrFndQpP7BITTOO7Vsa5VnpoycvT3exmfLcRkXQdX7
	bwi9EgU+cv/kXSVHlDW+K21bXSDsSzQBRpma1E6my1DSAbUQ=
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4ec1e7ff8acmr221501f8f.41.1797466669339;
        Wed, 16 Dec 2026 16:17:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Thu, 17 Dec 2026 01:17:34 +0100
Message-Id: <20261217001735.3242899-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, so the returned error must not
be -ERESTARTSYS: the syscall layer restarts the ioctl with unchanged
parameters in that case, which would replay the already-queued jobs on
the NPU and can corrupt in-place buffers.  rocket_job_push() ->
drm_gem_lock_reservations() can return -ERESTARTSYS on a pending
signal, so map it to -EAGAIN before returning.  -EINTR is left as-is:
it reaches userspace, which retries per the usual DRM UAPI contract.
(Fully avoiding the replay would need two-phase submit -- prepare and
lock the whole batch before pushing any job, as panthor does; noted
here as follow-up.)

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 570e536f8..5128efe9a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
+	 * the ioctl with unchanged parameters, which would replay the jobs
+	 * already queued in this batch.  Report -EAGAIN instead so the error
+	 * reaches userspace.  -EINTR is left as-is: it is the standard
+	 * "retry me" contract and is not auto-restarted by the kernel.
+	 */
+	if (ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

