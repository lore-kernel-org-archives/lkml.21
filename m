Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410445;
	b=kOMvxRS1w31N+I/HnchydDUkV944rO87OGRL9e9IYwMQxCjBep3B6KzPCdz4fshJ1iKY
	 PGcgdbqIFPUJRJN9w8gEYnCOkN+RTIpex+EbnP+pTRx99SPw3wS9/6QCVFQZE/AHOc7rV
	 bRTzbvKMSfjfNq9E6Jb77PyFcNXDJSqnw6FXfkuG2WZ8YXQBEuOnpgjsxtWykn6YA6VIi
	 hnU3UjldAGiZ+vyFK02M1c5A9VxT9DyD0O5xiIwSfWT44rpekEyh//Pse4kjiu+MlrR6v
	 cAdg/WSms6yPvFG/8x2EwDdYxC8dfeKPhgKToQgEMcpc4LaC/R863jjql4g/c7fyLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
	b=dkr1G3M23Mj66bfK98WuVNlUF6g0+Fl+LKVGcx6s4VT/PKlGgXkEUUVoodxgwNKxdck0
	 sjdhwks8Vg5OefxER7DDd4Bm0TmYODQ1uXIxwQQPlNb3YcCVXljLtm41dDwtf37edd8EQ
	 jR41nYqm82LhigJST5IKS2eN2bFfwd0ZUFT0nkRzZHBwYHJdc7GyXN14DEj2RqiJa+Tud
	 xq6aWQ8OSXZtGO6j+hYyQ82EoynzLg4CCmIz+/Jn3vBobvqrxZAvUsstTyHCT9AkZAAn8
	 RIAgFdY8wWihbf7lmKOWgB4Qy+8aDoaNe2/g1eRgWo9dZTuQjPv27OnTEX/TI76qw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=ZPrLSpf1;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B7A606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B7A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=ZPrLSpf1
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2199457c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797410444; x=1798015244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
        b=ZPrLSpf1AUI5w3LhFg7B1KH76iSUt0rVDbyQLfZcW8xSF8jXJwRdTwfvSZ9Bu7XrvD
         FGznCdT1InHO/5OvI/0ftyXA4i71CgQBOWH0/1luvPc/w8DzSMos1XHiaIOpu9nic0DT
         ekoCwpvd6ASEqpJq5TiwcGPdVrpbsVlouitrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410444; x=1798015244;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
        b=K4Kje2ev4/2ejB7Algw5v4o7Nahb+CK3AvewIg4VL7qvI709OQQK8H3iCsZwp2V2Dw
         M0mZPfnVazl4IgdFyGGDIT0o+DfqGTq/MOgmzS18YvECTaVb4FXPl41ei6IbusBa+VuF
         jY4ZFZTOy8L7snkanqC/OIHXE+bFk/ZFlh6RU4GQwt6gYw5EDbWdodHKY6DhpzvfcryJ
         xjG5+6Vjl3f7Kkitxq9hT0OSihL3L7Z5SooN0kuNdzhmUiVNVsqNqNELjRNE2RCKAR8b
         GlD3YAvGJwrJfxxJEnFLQa7ntlXipDBgLmFcVM0D5jI18IfdHcoX1D86yLYNsA9Rgohy
         SwwQ==
X-Forwarded-Encrypted: i=1; AL+hErFvSOr99kBjWwEDlnyOAMQy1NZJ2kARWnykHWGNNfOgKtP5FejSbX9iknzmnmSa10KRxP/KF+qJc/YWitk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIxQifofZnnR7EG5KcZP1g8yfKHPVhpFRfiHcXQmc7X0GBM8qm
	aQ/Vi15XgRAa9jeJ5kRv3eu0ZxTKaqUOrE/Hm1hhbLbYz6aWxjkp/QBCvcsJYCXzX/E=
X-Gm-Gg: AZFdTZfrMFEwrhobtHIS32Pr4Ulqormt69IZAlKWCq3j1rvSKSK9fe+BgNSmO6eZvv7
	bMCJGrACjRQV/lwjmrO2Bx1+Rb/dRxxliNt/v/Bd3eM2LCY9NlFJJ2p1x1MdqwGtaUzKeGFo/cZ
	FJqjJL5+iUiLNcHhP8D4XBEaedbNGE46MtICxJTSNt74gbDemDxQswBlJwZcy1Amsubj8Q2+K8B
	2haVtvcsltTNiXOoDABDXP3hdnFi0qeNa2ffMvbT2rV+6l2yRdLY89ZQiLiDJ8d7yjxT80FotNb
	GOkh54P0rGjWpYzKozMKgHfudamq/Csdertsr+fW31fz+OgqgVtTVV/8XrvOTiVgxWy8R5hikJM
	HLJTR6OqdZhGKrUePAIHi61IzLzRsy3qC0OIVeE4OVOVqL5mVPne1DVIWJRCRBcru0cdOevu2hi
	0myKun2KjNa5KDrNgH81OWmaiGAzcN4/tHOXgJCLPCla7RLf7XICW9GyXJgENUr0VHOMBthjAGv
	GUM9f97K5jzRU53li1M8Wz4xhprIRZWufSUyLYyPQY828pEBjIG+slJ4MZz9IWok20fZQDa3STO
	k2iLwDTWqHO0jvokS5OrR535Bvb8+g0nc8rB0XZcXw+utn+/ArnbGRuKvUeKRrnvLIEDBdICTBv
	+IZO3/kg6CNIcztWqnfqZSZcrtFMvNjm248M=
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b8e706b402mr1574809c88.4.1797410443727;
        Wed, 16 Dec 2026 00:40:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm9631163c88.4.2026.12.16.00.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:40:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Wed, 16 Dec 2026 17:39:17 +0900
Message-ID: <20261216084022.1098238-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206042530.571378-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai> <20261206042530.571378-1-sidong.yang@furiosa.ai>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Heiko,

Both patches are reviewed (Maíra and Gyeyoung, plus Tvrtko and Philipp
for the scheduler side) and still apply to drm-misc-next.

If Tomeu has no objection, could you take them through drm-misc-next?

Thanks,
Sidong
