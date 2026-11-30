Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059928;
	b=EPyaHfOjrTEGtWNWb6VQdw9TzmC/cUM9amCuNnEcwcnbZ8AmVImoFHAURsks+whMUQ3h
	 rVdC3TfQeGGutsY0OBkAWUwhedapVXfazyJnRwvzpM+2iT8RdJ7E/fpkfhn2bYmhH4mN+
	 PgwynfzrJKL0+SBysDv17kp9Tqa6CVDlHqvKo9ISmhZGQZxzkGqFweyWFI3+inmarGuO4
	 qnldN+T3udpDydiVpA6c5MursW2mC8kXaDrYlP2sAwotcJr66BpOrbn+0Wq4fFSDx38lE
	 PfcptOewXhEP8R+0p/uUw7Lh6Y9U5sOvyLK7DTYcxs8Xi4kgddq/fWAkzduEXeCDceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
	b=dB7mvD1Xo+yMKnv2njyYzLjxv+nQ7ootw5/mmEdcQjxk8Ux1WrJ211hpWXYiTU8nUgpV
	 FUUnJoMRvABK8dMDrW7IiPPbggjr8MWJOtuuc8GI1ZLVvzl1o8U+KDwoHI7xxQpKA2DSz
	 0LEYfUwC1OchKRNvsGCED+XfwdB1hW7iXs1cKHYsuFIdxbwoOtmFCJhLKLij1D5bc775k
	 rRIxtRq01ZZMb4hDjZziat7hT7sMd4Q50DxEeLZokzWTJz0oftAr/PjdlboP6Ge09Ga3Q
	 0vgqGCrU2DNJ/lUM0iKLLZNchZG8HBMC+Kcb/2oLc0sZ9Ae0WB6wZXgtpOOe2BRGs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifadFlEK;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B29606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifadFlEK
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2d380f6aso115427021cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059927; x=1796664727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
        b=ifadFlEKIhD/OdOKj3yIeqsLg4gXzxQUDA61VeGtBgnKxur10TH2T5L33Qz7GUMSEi
         WWvm7OZ0BerZAgtP0l2qVuclyYEKCyYpIT/TZAakzoM4xSEWg1giEASWth/GeryHyj9J
         Ze8YnTCfuEd13iltEITdUqEo2fnuAyHaexq17nbn8s8ETx4IuRzvFFLbthpsC/e2cHgB
         c/gKSqeGfQ83R7Ry+Y5I+r9a9vzT6ZyFtGoxxLzqCU/uESiaGmvHU7p1H5O1LNhcEOQk
         kPo4Wh0T6Yyi4T0Nb1Jv/epoApD5XzIpzUPlTYkugPzsUhjqZnirVSCwRN3lpd0PWhAd
         6xfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059927; x=1796664727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
        b=honJ1BZB2HfA4VnlhVvl6L0m/5zmdKRJgrQUoIPsOHe4mB/YnCYGALVkPQ7gbtcDED
         U2xjQmK/wOV5aiX/OEosaElZ4f+VnMjROo8nwuw8g5SznpVe/N7dA5igXuuusB5adkr0
         7qfulI4AtopATJe7gifrfFjLTil5pECytRzUubP6g557VW6g+IdW6i+RB4I1h+PArdtK
         deDeR/kKIlQAlBW7uv9bjkMOxdCLz5hiYyj7hS71efv8TkeYUoemyYRxvcZ1E9ifeF1/
         2KXRVa94TLS43/bfpwdDexJtCOUS85VjkvXqM3+idmFt0CApb0zpbUifXTyi+cJhZZOI
         Fkag==
X-Forwarded-Encrypted: i=1; AL+hErHn7W+VBAPwfWtpS/DcM53hX19uI6LFy/+Nb33RfR+BTfxqzguBOeih+hwZyvr7I3e9n63TzHoGQJS7dPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rr1dPyx6sinPjYEo7G8zkiaXw1s2Xl5v6UBWNRdIhPP1OrTDm
	esNqT0byNx3xVHsVMpxp1+jp1Vk1lAucXk19rarN28PEXgVbKeTw5DsJ5lMLLSL38LP0AjGB
X-Gm-Gg: AZFdTZe/x6wUccZHVqzHAaGdqBz3n8+9DCXFCDLRKmBFVfzG+W7LSiYx4RIxO1S/vcs
	TVHYdL6djENTJsfl6SZb9eKgo+4R/kqO1z4BCAT27m1yDU+e257fyU+0jNHJbsTz4TlyxEfS4wz
	l6D/9sqcY1U4TOj24salEacleQ3xUI9mse2mslbu3TpCzoAb36XlVbPPV5kCOHVToKTtQ2jcRfD
	hfXA4+Q6oQA5MwRuNgiqPacE7dRVjSc70TE1v67fZ6Ii84vki1wotsI/8uPXqdoxYxF8xwl6Utf
	+2ae+K5SEVdmgKO67oW4HKZ1xHRJTcb1tJM36EREPvHqs/AW4z+/8itHRdGEwoTEjZESNc5nsGq
	kB855gm7l1d+lZclT886DZmxon620Ql2S0xAif18OYvDLJdOSJv1NIZFknMPIUTlh3HirmB9cDe
	LQfZWjpNWqvr8Azey0m/UwTjprbgpBIYpW5NR6j6Bn4H0OrvRQy1JuYld1QSWRlzCO1a6BB5U5f
	RaEjhEx3CRhaxsvZBZILUbvqdQoq3WK1R3hyKVbwtazqps1d3a7dGJZyJpxuk8gKc52fAqC4eQC
	7vw/oD7prz8tU5Y4mhiija6mKx5cM8IsM0T8bfJ1c0vhEWNzUY0nOJVItaUcDmtgOd1kuji6H1j
	BxYndYt9NtflO0H7IGSblMm6so/6itqr98DbSXQfGCrPbap0GymZ0gbU0EXStQOg3NJ7JFa8cMT
	36Ea6C+iaGX3X0A9m4/1dWPWR8iRgF4CrlxIEYVov33ePUUfqPnLiZGriWKl8VpIm74bz0ftbwC
	WFNU9wPBQL3wQvW0pvk06+3znyZArMxAKlZ2vQtPk6f
X-Received: by 2002:a05:6214:4e04:b0:920:fc07:1e4d with SMTP id 6a1803df08f44-92134b14149mr545645956d6.43.1796059926699;
        Mon, 30 Nov 2026 09:32:06 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm295897306d6.45.2026.11.30.09.32.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:06 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Akisaira <akisaira@outlook.com>,
	Vladyslav Tymoshchuk <tvlad744@gmail.com>,
	Val Packett <val@packett.cool>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Haitao Xu <haitao.xu@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/8] drm/msm: Attach a driver to GMU
Date: Mon, 30 Nov 2026 12:32:04 -0500
Message-ID: <20261130173204.84077-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
References: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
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

Tested on an ASUS Zenbook A16 (Glymur, Adreno X2-90), backported to
7.3.6: the GMU binds, sync_state completes for its providers, vkcube
runs, the GPU runtime-suspends, and s2idle reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
