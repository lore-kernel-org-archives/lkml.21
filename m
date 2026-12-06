Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580029;
	b=E/vv8mePT5aNxotG9ydTsz0a1JAAILiaAlm5mHRtEWZNPpimKgZcQ8yETccGX6lzH6EZ
	 Zh2HpUbdAtyKtW7Y+rNZxMdmSD29L34V9WMlFefk4LN9DwEOO4uoHz2zsZn1dfLvD4j73
	 ktzc0FBSAQkdIjxan06zeTk0Y7pnq4WmR5D9+EUGmKVMQoXw4ZJuesG3qCTGg1SpsEV3h
	 KesxPW0GUlFKtcX58KQz+j7prF1LqCzQ2+woBnCfqbL3kOUuQjBXPr0guQWoxjYlDt1xg
	 1WHudsK/pL7cSlH7x0gRN45HO80JIBKGNRzawBtZQYlWzcBtF/U2/W6p2pBgjnDKvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
	b=R+HruDfE12681tM9XLsifsgSsoKVPfdr8R/11xMAuP6Air4fp6/4nCUlKsEyVUF1Ie3t
	 cssTDqNR3/Ey4or950hPxywL0KI0v3nW0w/pv4OTIUv8oaACd0Ds4keAfdcMtBalcumSr
	 9I8Rj4oiELJOB1lxP+lQSHet/svKp3WIEIs22hXsuKtfkw8ivqnfRVuvkVq09cZQTwZwu
	 AY7JoIkmOKmdr2pTUO6Y0BANz4Xw0PtPXEu39hv0VsXU09HImKd+fMrTAuP3Q0PW6Jmzj
	 wfMKxgj+kCiQnMFNcsShZ0UgN+FjHiqr2SG2CW5SyAInD9iYoK/kzjFwwyhqggPKEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c1taL/jk";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549D1606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549D1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1taL/jk
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4371897c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580028; x=1797184828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
        b=c1taL/jksmTKt22yic7+7pjl6eJbXv5mUhgY7gWpftlH1y+HAul1yEGB7PC5EZOYUB
         xZJvrQu3wWH8y/PKMGMxLMyf0YSNk+ZgrJhNo8YihcXw8hGwntMjwOoo0VQH80WfQfOP
         vm2mHMDgYu9vW8JTwuiVk9dvvhdXiy9G72hiVXAQ96o6DJrPRR+ci9cfEi9+lbNq+HY7
         4cOPp+iA+G8fDv6BL1AaannarrzyuIqf4K6UsJuES0OJVfoAZFJz8wk9VzqL2yE559TK
         aGwOLF9tPnHFhj0ceJy+wrF217VHYrE3/RWCbtVbnAKpNJWZ4zU98FWva8eQl8/wB1kY
         GrJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580028; x=1797184828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
        b=BG9j9SBw7eGnXjzNodDIfZRl75IWY5tpMayTFZJ7B4dXo51Q9aOCqG2e7emUcIBRqG
         KHwYtfb4r+Nxy9xrYQGs4dyibf/LZDjIVkwhaywgBHEslm1ujhrjq4PjvuK3bMeuAhsD
         PEYAySnkkwWPSGXsEZY6XOwTkFR0AfmhKJeDg5AxXEK+1FRdIBWtKhvbjcD5ZFFL/nAh
         GXH2SxQllRN0OFNyUdmJCeDfLTYruWnx9PvGhD7shQRYK965f/DJHcxjQ4WYH3zh8tkv
         L19iH9N/Bx3nlc+IEpkZ8iaT7xu16Fm5UjjQueSXWLYZS7QcYh8nVEQE+W8MJheM/jeL
         il9g==
X-Forwarded-Encrypted: i=1; AL+hErGGSn05FCoBmzFJpJRVL6L6AIEc8LJ9skYE/q37KgEAf7fbF0zMimRpebK21g1oLp0fpnp37YFcYqj47aM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TPBKr8RaNCUFIDXeAv6gfKqcytZknW3chJfFmvrpH+dblB1WI
	ULiDchtzUnJLnvEUuk0cgvcs9YsLhoZrowQNeXUaXJssXzucvv8T90XH
X-Gm-Gg: AZFdTZc82EqdGoKZXtLOFi4sFSjnkLY+fSqv7/l9UTbus5HzmEc5YODe/a6WoUAHH8E
	u5u01HIlJiDS9NHnlHh1ZFlMNneVs6yvfamqE/wdDYhg+Lnjn3S7AOzVSqtDgubi5cemJeRrR1G
	iYqOy+tCVE4nB8KkAwpPMnIfSTjaj1xW+PC1lqpcPcJlcnWqzA0fctZsrSKinQ2h+kzQy6q9gbm
	xCYiux1zuPUh9s29JWwwdTkQXdKn2lpTV9QUahJ6onPHqwWUzRDpSyzzZHlw6S6W88NYhV2EmrK
	aIwR3b3ATQCprRua1lv6jleWAOcejXftDarduR4xrGOY+iqH31464Bc5/8BnoqyydlUnUFxt2MP
	7oUkqrMkC8a1nnrrf0LM11l6WEmp7k7lzHd2O1Ypwv1PTmeVPEde992Lboa/DM97zSIhw4s9sXi
	kc8g+MduD2PJm9uN/fmt2JFa6sifeh4XWmsmA/62BQEEuiwzt2W+bftn6iad0gfMpqGgfVykFNr
	VvWqARCzhTbmNbb0M1V9TXZA4Z5P1sRspQXHCschIOt1Heb0L+TseUaMdtsXKcuLqoaasz0JhM0
	PXWnoPXH14sMc8fx8AwURse9k73V/IUEj5Juzw==
X-Received: by 2002:a05:7022:ea81:20b0:144:eaa7:2763 with SMTP id a92af1059eb24-1b5d70d63abmr7227083c88.16.1796580028153;
        Sun, 06 Dec 2026 10:00:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm25680653c88.10.2026.12.06.10.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:00:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v5 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 15:00:06 -0300
Message-ID: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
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

Changes in v5:
- Handle CLK_25/CLK_28 presets via nvkm_head_clk_hz() on nv50 and gf119, returning 0 Hz for inactive heads (htotal/vtotal == 0).
- Expose sync polarities and pixel depth via nvif_head_state and derive armh->or.{bpc,depth,nhsync,nvsync} from head state instead of connector/DPCD during probe.
- Preserve hw.vtotal for interlaced modes, reject vtotal < vdisplay + 2, and release inherited OR on readback failure.
- Program HEAD_SET_HEAD_USAGE_BOUNDS in corec37d_init() and corec57d_init().
- Tested on NVIDIA GF108 (Fermi, dispnv50).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  15 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  17 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  21 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  28 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  15 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  13 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  31 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  29 ++++
 14 files changed, 342 insertions(+), 25 deletions(-)

-- 
2.56.1

