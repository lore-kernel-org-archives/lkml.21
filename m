Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531145;
	b=CmnbfsxfXObpyxlFUY7/n8u7LRSsWndccQIx8f7/UZuLzcB0hyYr0d/0mwWnhV/aGG+q
	 SzOvtDMywMLB+qgAom3VgjxCo0EraRcJ0Ck/ej7fIjsZRE02mTENoKZgIWQpuligOMCjX
	 AN3CAvCcIi+XW9i5mjZW65w9VhQR1Y89mV3Hf8oAXKVE5bchUxg+5IpdyvIbl9IJ97x18
	 oCruFvdM3esv0FL9lGq7HIR1PRv1Amr1/+TBPwj7EwGPBCJuf0uVl3BqB5mLJRM62Rpcc
	 9WSbQqHVyTwfwEMJh+x9iz1QvFdx3HLB2HOkE2SOGyVjc4gGJlBq2umI9uHq7yEblaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
	b=sKuUtTB2vOq8xdH1FOb+NT1E5X1VAqNRdmHVe6DQIJk6b8YiOBmfwdkqCBrGoFd0guga
	 jbI6B4TtEtaYsN7W7fLQa/wSa8iG8bUYslbkDHPQ5mUC1cjiCaF7026VqvbITD6O4IoPM
	 YoWEKDJ4ykHhG+bcchgFO0nHLFCHaz2WKO9QUG9mgBRhmJPaZObRioy+2YV4BBuel9/vl
	 ngNo2ZsMIvsGI/psNr7enmWch4BuCMOZWv+3H/kNyqpRIt/tEgWGFWnfe/qaNG2e0qSrQ
	 1HREKDwIgcslZFToR74c7y6DAdt3TAbUufn8ZfUuDtsiBOy0xp3okq6rQEZqmgLmDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=i1d6jz7H;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759F4606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759F4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=i1d6jz7H
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1127761a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796531145; x=1797135945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
        b=i1d6jz7HVONGNjVaxZuWArd8orKTfj/uhmWuc/ex4IPenztBtpyA1sY+Km9QLHseh1
         WDPDBrDuoJLg/WVW/qO6C7XFTzYeTe9fqIalB4YlZ0euqJE1HI9reOubLm5SohDfNyr/
         jIH8iinM0kl5yINQoJDFSXfeBjq4Ge4fCbtfQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796531145; x=1797135945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
        b=PYk0FjZderbWg/L9HrsufpfCz77eMlFLQGrM5QDSVtH+shb0KeeWRBAHMA34M83gtn
         9hUyhqiLzx+sDBelZcaxiDg3IV5jshyD9O237udfN96MqOgcp6ZyVbn6piHlLAJJ2PFJ
         dfjxZ2BDtrO2vVrVDcbt+Z0aGSVU7xGelBJV5Rr2P5paoub03WJuFMs0uYHC6KAKgbyn
         eEGJFFFMAN5Ec5Fl8Fgpr/DKXen2kF3/VClwGiqZVkpoaRM4UujZ0Qkv21hZvISDG1PV
         VQT7KebxQgYyr4CTR+hNvy59S9oWZD7ZzlRouQ9Lxn6DaMJ488a58ApQUxObVkWcBlPH
         z8pg==
X-Forwarded-Encrypted: i=1; AL+hErFHRI1Gci8iXsO/ut0NpQ6ekUbAGT1wOM7MHnG9uad08UkotsIe+ZqMYIO+q/gPmq3WZwB37IHKSjyr78I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPk60XGBtZSGlQUa5iQVWrXu/Q5Slyhpt/YnhtB7DT9GRZmFZb
	ahXEBx70F+uVNWMFFCeqn3WsSrvnhd2oUwwK6WEg3gkVTjXbVY0d06Ml0L25TNIinNI=
X-Gm-Gg: AZFdTZdtRB6hV0cgLfUT54iu513/1D4iVGsmXQ0TKwVH7e732JTn+fD3qjYkrogTReS
	t0R8u/zNO9AK3qL22bI1Zaa68NOD5VTLIT4MNz6DDkM+Cj1bHsAtbsaMS4lVA8cvqO9lAkhutbY
	YWtcEsIVB49KCZPHtEuPg7phd0QbHh33BxJZkDEvpHoNJS2flguE7/6/o8pOT30+vCqENIXHFk0
	PmA9rol9p9cc9mZMI0dqdFIi3yJZvmvexYAKTjvJ6+teP08m+92yZMCXtVCdKafuJNoWn5Sod4T
	flyk/QTp32qmIXgfwjVV6oHoR4x0UeuWs7Bftg1EKdAZBlq6qsLcVJxjjkGwLU0RU8B/z43tuSx
	LTu2qdly9S1IX8b/mrnPALDgcLkmmmcp0FjWMATRpjNs+29stguhi4wa50K4Ey1y9Q0LkSRPP6j
	j1QFcRPGPBaMTA5Wj0vbkPjRKb56ki/0/L/wQn6WyYy2oOjwu8mpHJQKuz/Nzzud3qvPjqxSJxh
	R0xeJZmrotDx6kjEf9BWxVts1MqH5ryah4xWPieIdjfB8jMkITSYVQ1WW8HPMuwuiiexchKhd2n
	s27RBaVd5yYtUGgusxypTTkSVg+ze7A3rxfggZILuz2z/64NKyHGqF43c/XkIY9Wjgzqe53E41l
	YbsStzFFDosRN
X-Received: by 2002:a17:90b:274d:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b5e06579bdmr6356912a91.15.1796531144790;
        Sat, 05 Dec 2026 20:25:44 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm16103270a91.14.2026.12.05.20.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:25:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Sun,  6 Dec 2026 13:25:30 +0900
Message-ID: <20261206042530.571378-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120141225.789350-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai>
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

Hi Tomeu,

Gentle ping on this series. Both patches have been reviewed and still
apply to drm-misc-next.

If 2/2 looks fine to you, could you take both through drm-misc-next?

Thanks,
Sidong
