Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281122;
	b=Q2/mhwBQdart6OJ6M5bC+aGIz6pzO1dtbtpNTHZjc9Xb+DUYI48x0EDsTIO6y33DAjWz
	 jAyu7c4g/CqvxVPXAfU952M0XTd0WE6Cb68ozjkMo0fnW2ystEA7x6/YyvPMc4mMUU5xi
	 x8vdXlR2c/A4fuE+6llvJUeu7v02zGTkEhG2OiVlxXQIu+SLGdcwLtzJHWWHtcJ0ppEEW
	 CG7zgwhrgiiE168e7IsIHYebQH5e0jxYpFcviYNIQgF2pPH0YlUrnNJzNlQHUSPRuNbz2
	 sepXkvaJ/Nxev3e0tx1QSjf8LdSsxG9/tEq6Q77Fm/sPR+nfFYj9izoNKLt4P9+6+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FNICQi6cVQ8IncwkYKDgKX3toPpId6+2lTcoDqgAMwA=;
	b=wV7XEVF1+W2m36Rd+aVzGipqTnpoAbvGBgU4nLIn+wcGk1XoYWdjEQ/VZacNec2aew3g
	 PPZV6QgGzRH6nfLZlrqlTLj3m9WBw9SsIdtc9VQTx2AfYex3YXwtopYYYPC9Utzd9FypO
	 NQ6S7MxgNO10+2B4K9bOxzqwDwXOuR41oc59MHyhMf7xOBJc6neUW+k802jZBKYJMghgG
	 uBSMi3xMhrzUj/BA6hqTAkv9YsKKtoSNj8GcMDuGfeUB74poctVfm7tA826KTD/q8Sd9g
	 ZYv+4zBT4G4q5mIucZWECrComdkaRLVMtx5AFjmpkc7O7wGx4mXf1y2J5GQ+mhAZB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4313F606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4313F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so6317885a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:45:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281121; x=1797885921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNICQi6cVQ8IncwkYKDgKX3toPpId6+2lTcoDqgAMwA=;
        b=1FxjMZwzb5GG9o2XrEX+dTXpUQ9yhSpExUtbkKxPLJv5J7gCFnbBtGKUeNHP48yOIG
         EKkPuq3jgGNhD/Ypl7pn4Ur6FRarPdK2IILXEHqcgiEYr3khCmPiwS1G44dZtSQuSWlH
         0lSdPqG4fNsj1Z0EpcX99Ojbhtp53Qz7wyx/wibJILYwMRDpRBHQgMGw54addF0N50QY
         HrqurOEhGO36XqtIzrgCW3CovmGnPluc++pp0caDADEDXE8tY60MYE50xi5GdUYyokBX
         PDNUe5JZdfSPwT7yiseE7dhv2hqVk9n/9n3EE4Xe3xFfg5d5zK9pCLJMweNxFhibIfEV
         WK1Q==
X-Forwarded-Encrypted: i=1; AL+hErENAB2e0QxbbkqLaDZnNzYioejnfIdNKNiDOFOXwJP5Vfz/HZMD0rDUM98NmeWxjSTsRAaEZ2IQdXtS9cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pOPbxTUn2gCwZtkfS+Zaa11hNbBKlmvNfqgom14pKJLVI7C9i
	hd3w91eqrLQu6dWYrNDMhePGungE8s5+IesYQGZ9iy9e0JMS3OjFmRxc
X-Gm-Gg: AZFdTZenHF0DMeJs4MrNJMCH4f2B8zpqbjTEqOf1VhNUiK+Ul5/JFP7vGroRX2dYtvS
	zoTYuiVeG/OczPBLevVvyBf2nPQMtKIHWzEaSeBJ6GxeuQNgrfXj5I01SX8cu1LN1sDX4wg4CPG
	WW9ckibj375potE86jTChKbY+0+qWHo6Gsv/PHxIvCOI3N1mi9iKdASPHMfj/L7gKOmIi0p6+T/
	gb7Z7bG6iv44g4uUXeOjqNfC9T4j0CpV36uw4mZPs9ObC9eEK4r/Y7vlPweomBtOO4gfAfO2hev
	08d9XyBBA93nBIExYpnZSOB/dd6jVd+MuyKD6vT92iLsRBeMp4PvFd2mf+qCmtLkq8znciHUaO9
	hwDbx1AYz/Xm4r7c/qjnYpZlW6s/w0l0fbWj5FsD20LQwkcvOmhTJNxz65Ic07hJA8s2GJ+Sl6o
	87fJl809JAMpvIfE/lb0e34v6to7miaZXnOnlg39c1qwwaTi4DHH4wSvgNrxGBou3R4uU+RWQq1
	xdFGoVDNU+KGbZFnzvCOCLo8F4KBBJ/rn9OnF7fEXrrzsIerEFzpR8brE6zyC14JNGYI5NdLkFI
	LMxGKhscnuP8njwsKKy6VunIQELfKUGrVjVmiflk71QUK1qjLJkY3U0ESSgk4L1i
X-Received: by 2002:a05:620a:d85:b0:93c:6e1d:96af with SMTP id af79cd13be357-94afdef6576mr1580496085a.49.1797281121006;
        Mon, 14 Dec 2026 12:45:21 -0800 (PST)
Received: from 0f775ce96558 ([2601:183:4602:fe4d:519c:99cf:e2cd:daf3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad7544c6sm11241585a.28.2026.12.14.12.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:45:20 -0800 (PST)
From: Dominique Belhachemi <domibel@debian.org>
To: Andy Yan <andyshrk@163.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per I2C transfer
Date: Mon, 14 Dec 2026 20:44:51 +0000
Message-ID: <20261214204451.16261-1-domibel@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214202652.12746-1-domibel@debian.org>
References: <20261214202652.12746-1-domibel@debian.org>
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

Fixes: 412d4ae6b7a5 ("drm/rockchip: hdmi: add Innosilicon HDMI support")
