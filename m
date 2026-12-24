Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154946;
	b=GaXBCpuLjG0UwwVIfkSl5rwmt3JkEZ+lgmhN3oO64/XM02vkB22bsnk3x9QEt5qZzxNW
	 8T1U06Z0o7zQfj5ArD0tVUXC1J9+3491F5IZycEh8La4Ek7CeyNQKPb6gWREdwVOYV+lh
	 igueSUR1RsWOzEcWlJ2cQ0phahs7P2vN6hgellW+j6VZqb2opQKyQUrVGVy/9g0wDVaq+
	 b48F72fnaTUxTdum85u8FwoqmY63BAb8PLag+a+vDpdpgfmy6ViYWCEZy0KtsACyJqKt8
	 HWXOCPaMZpIgdjuqErqguoL56IXMN4jvsGJDIyKeMr5664w0hnFuhKCA/hUMUoogJUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
	b=GMn0uY5qeRRNYFO4nBSlnqeXWZ1UrOzk5cYdlCAqjWFob1qekpeyTlDLRZBtdRDy+iCy
	 FRGJJglQaJGwF9yGkLf4pfZQlfCFxo0RopvH8hSsJzVBPVT+Db79UN1qnyKe/RlBvJ18y
	 hhU1GMRzxxNXj3yXteamlXoNH3C2F/jw10pS6S7+sN3uWfYcJf3BJJ/BvVS4QVljQyW/j
	 x/pQXw+WXXTDnfKHoV/gpuR0Fair55r2+pJfu7VN6VPDwfAZA4NYrCMqOtW4baRu7sYUt
	 IWSE1gGoWV6Q+yIT/c2kDqdnIPIILhwYsA3OPauycpgD6+y97kbMSmdJ5dXB5qgpOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=poKhGwza;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CBC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=poKhGwza
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c649bfee7so234508485a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798154944; x=1798759744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=poKhGwza5heoqCYAR52DcYRXYdmlqjCXU4fhzrSFU4W11KFprIKmhsPGsWHdMAJ3x1
         KIb8HZCKasj45YJ775P6EZpHVNro6M+NnMbtIuNj8KYgOxDM2ow9Kla8v6rZP1Eu9PY3
         +X8hi2V0GgeXO7b0nDrWhzS8GKUpn4//GjfXXQzGzoV32DlPk7xT4SmxnqCr/6uu/8c9
         RjO/fEYJm0ZbBwK1CQ62uxN7/eRjLYfI8Fzo3Z/AmCj027CtotWKvrPK5nDF5ShA2wRM
         jv67t0efx4TNPPDyC8TjnCyR0erpUpoS3z/GEQoeHE7qBK4p2jusylp3vn+Ge0fqeZ5x
         N55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154944; x=1798759744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=ipnwg3olwvTVfQgfBC3REzhReXvTr8mK3N/PkJ1U7EhvUjHoLnrknxItR6ntXr0wZF
         /FB6UwF+/fDQMSuL9sKfooLLJGHXTYiCV7Uv63soIY2cULtZi/5LZUrWcVS0LOtypxqA
         2X2be2fq9GY9QGPACUwWhjnlT+dufyyyEIfmXi+ZzkOu44p+6zvsCh14Q6tx+J9owICT
         fqq58DsJs3asKp9bXshbG+zLdlN118Li5TiwOTsvNx2q6obJwpVdrYKtcU5kDy17mI5n
         MlF98j32HN0/4VaK1wmYggcgleS/fqtfuc1MPih5xlU+kUEX6Fw8swHSXQljGg/MEeYG
         2b5w==
X-Forwarded-Encrypted: i=1; AL+hErGJP5e5ncOObGsxbq231sJo592kB8tkiFg9UoVOAs61/uQ9mjKURpDIJT5BlF2DUzF/k4nbTEqUo2/vxmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCbuwDjjzbgeJlVQxFsD6udppjKUE4pIqfmgU2WQuBMVMp+od9
	8prDPqK+ic9tGilIev5ST9p2Okr0E2xeh7Dq6Rf1ZNAsBSW3xfr6bMbQbDRYiOHpco8=
X-Gm-Gg: AZFdTZeL5Rd6Derk7nAgcWz2rRiKDsAhwbyRbP3a77rYh1w0Pj7Dk0+4ZGaJFYo8JoT
	ualBPFYCTImXHKM2iintH6sQM0Jo3k6h4T6RS9Zf7tYwnBD9/Xt0iA/Fesl8tuDyuw2QiNRIxVf
	0Ka8cUGbGPu6UilIkPzKEm8e1q8N9URpxu+Wf7RYpFUAg+LXonC5/PGkzZ5G5MLjsDPwnm4+nLz
	GwUpVV1aB/c1xrP0vZiyEzZ33j003Cq28rj0OZt413G4ALkfppdSnoXOA3drvva0dGzQFnj/cX0
	Xlwci+RXkS/gb3n9JvV+aVyz/Ofm2Ml7sBLe393sK5D9oDanFakpE/6TUBO7O71uSAVhQcVe5PQ
	d9jmNlw1k3j1dKiEYRXWzPBs/wx4tD+pNH/T7RG4ivTKLeKS10z/tXCR6ZB2yzW9ViOJUEBmF08
	aK50p/d1jsdcPoWHQ+CC+Mbri2kskI+QXXX8PO/Xl/Ktq3HYZ1lQ8Q5BdeXwXZjBYOi8PYWBVEu
	SMxlOSWb031n26yPTqvGmXwi+g3z/GFZ4o/35qnYJza6Nik0qSE2ND3OV0JXOEFu0x/Z8duoiFL
	O6yzNNxJXQm36iuemxOny0d3/0c=
X-Received: by 2002:a05:620a:44cd:b0:94e:c429:1f15 with SMTP id af79cd13be357-95629a30f96mr1834215485a.2.1798154944550;
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm1417784585a.30.2026.12.24.15.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Thu, 24 Dec 2026 18:28:57 -0500
Message-ID: <20261224232857.5670-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

Following up on my earlier status note: the organic
disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
DisplayPort hotplug stress testing (12+ occurrences across two builds:
7 times on 2026-12-24 during one hot-replug storm, and 5+ more times on
a later build). Every instance logged:

  disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  Failed to enable clk 'ctrl_link': -16
  Unable to start link clocks. ret=-16
  Failed link training (rc=-16)
  DP display prepare failed, rc=-16

and survived post_disable cleanly with zero EL1 synchronous external
abort and zero reset.

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Best,
Liviu
