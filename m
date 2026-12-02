Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188058;
	b=CZoKK7sPZX3SingzTclVuGrjByu3jp+Cd6dtXOkdcrBS5KfqPwZbNylY2055UBqEY4cE
	 Fd26uht6nu/1HdWoHmB7pWurTArv/vjhxEZTv0ICWfjE28CBFiEgNMFmMloJhogkliujs
	 YVFFyuVVUXOz7U80alLp2K3gUaKmtsZXQ7CG5AGOEgiC7rJ4H3vkWb9jgSUx04kKg6S8m
	 e5eHJYFSvgDmA9XNxLXlZG9go5J3k9+TR4/r4sY0TTjGTE/gTyPg3YpReRYTzroiiwtRj
	 HhNTMuGLTE71GLtDnnXzQ/ROsAr/K8C2DpatZ8kJ9qUWyDXKQcHcDDWCeufFGHiRzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188058;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
	b=IlLeVM4dFxOAtc+i87DrAbA3hOOJbPi8BIuewSBERuxxSs3mI/S7zwlGLg9eUWiWEyuI
	 1QBVM1/BBeb4aNfi8aib7aJOivZEkvPg81RZulaqJn+suiCca0qxE3QC9ArJmiBE26y70
	 eQQOEbaUbpkxdEWIlEcmJ6oQBUgRqzua1Yew+WCiOTWOPFnELzVVFZ+3xMmrIrCNSuLjB
	 jhcjxBaMVGCH1P7x7NJJtVv8l+OvlzO7sgXFnPGWgcg+o0XneeqpwvKtp7UCZiXdk1a+t
	 EDcBPlqDvn9i7CDWga7m9byEUz+jtQFH7sy72ITV0ZlEZKAO1/Jh5FZinoenTfuShuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KxCYLvHp;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295ED606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KxCYLvHp
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38431138772so17208592eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:07:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188057; x=1796792857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=MvcknCs5jNGQdI/l99AfpYoyhjnvh5UOU+vbpUSlIlqNN8e7A3QbjaA4TZtMAWSML2
         STpNMCXvgsMCejvs6Rl8UlvkigQEG5ncSnJf+3rxNAZp20KxAWqKc1uz61zEzPZgVwXp
         SOCjQeuU9kqeRDrPPPD0hQ5U5yQ6Ea6RnWPegqHbH9IvWQPEEOOwx3v96rAUFbFOEX/+
         jwevHcimZpmL8PTdf0sE9uJcp9kIMt6phQhHJjxWHRbppC/a1HygXbwJ6n2LCF8WhzIL
         SiUhDqxzWpbST9rz5hy8DChC/d1Pi0t7PuhyOqo3jjA8VJHIinEZu2r5hx00t/cM4XuE
         Kv6w==
X-Forwarded-Encrypted: i=1; AL+hErGRLUuN1T/TjSBPPvTaf9FBnMQ6frFplCuwbrPmRJuEjFn9XqMiofsWC0zKH1nVa0nQdyG9v0BY8Tuhn6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LSMQR+AMEBzgIXwxfMUwEUJGPbjGTO8LiH74L2/EH+nQh5nsr
	MY1bIp1SJCBxQ9Kzweea/eFIbPjKwwvawn2MLRL/Z3Nba3GzdjR50fQxCB7vNVSTSYD6ZU59rR5
	LSn91akSNm04QlhqV+0fKEnjAzqx/++STDrU0gKeRXw0b/YSmMm4mRYpcWXEpgIEW6tx9RfIUJY
	Hb8MNQL13O5Q5HwyAAuAB3e6EzzNMDn+eFYx5J9sEP8T6941sLI7/N+MxqOWBzfEeukIjrIjXSF
	tZvt6TxU1YyH0PdaCUugBWl
X-Gm-Gg: AZFdTZe7ymxbigktLuugL5EliP30nUdhZRTNVhE8843oxuJ4o15nBhonCHme7eYQJc/
	zM1b0OYJ/Z/7EGOe+RmyxsU3XSGBlqEP1jgoLNXMHgacHNAtrNEyEst6VvtN6zp42vA9ecrUpsG
	nIPGHbTpS8S52jRWTCs01wrbEToa5gZ5pejLkpZmMlfYNl4BSkLW52xazTdguudZATmwrllqc/R
	i7h6E3a9haciWUVQyKktZ0L9X37yd39G8Jw4GOMKWWBqmyao3NWobcG4Wi7zViisnhFaHyICLo8
	a0jPK2zp+HBTTaSs5Xvw74do3lK2oXbW/FQhbXrdLL93UPSDHr25+mehTiSPMhecYZWOCnlC/u7
	fsjpHB63l+a6IbrDCHel7JW8QiFZ10BeDBhWz7BHx/0ZsOQcAOUTMDaVFSBj5ZX7osffNTkgXy5
	61WT+8Q3IVAx70WoI2oJGesmSNhsRKHYJAejKd0bcp
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id 5a478bee46e88-3872e0883dfmr2372801eec.31.1796188056928;
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386c7c627b0sm4399428eec.23.2026.12.01.21.07.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so10845912a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188055; x=1796792855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=KxCYLvHp0VmPESdFJUvXezeWdXjkDczPIJ4JGASm5hytycqiC048q6IGx6/UO3zxAB
         aD5FSZXZWzHekjWwAlwt1xOKawPAzR4RKa8eQP6zWNcF8sA/TTnlpFD+28Tfc4yENY+M
         LXfGDTfvsy8YHD6MIfLdg7X5WE1KapRfe3V68=
X-Forwarded-Encrypted: i=1; AL+hErEi/vaFE62fIJ74py1suMHqEZQqMYvY1Kl6TsIlSJIj04Wm4cx/h1ryYATx6SdxyDZfsxY+p9chTxxsf0Y=@vger.kernel.org
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046350a91.19.1796188055110;
        Tue, 01 Dec 2026 21:07:35 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046331a91.19.1796188054689;
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45326054a91.14.2026.12.01.21.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: bcm2835: remove redundant CM1 LED node
Date: Tue,  1 Dec 2026 21:07:32 -0800
Message-ID: <20261202050732.4065873-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122090754.193072-1-artem122novak@gmail.com>
References: <20261122090754.193072-1-artem122novak@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 03:07:54 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> The CM1 device tree include already configures the activity LED
> through the &led_act override. Remove the redundant child node
> under leds, keeping the CM1-specific GPIO assignment intact.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
