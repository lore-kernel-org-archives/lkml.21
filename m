Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730354;
	b=PVUMCQGAFFQlQdh3XNSnVxXj2D/xUOLk8C1NoInk5XQaUnVfvpMw4lH63JEa6Oyj7SYa
	 JrtBkfY1t+Qv9QdvPE3Vt+lwYyBSLSyWwo5IxUjMNR/ydcCkk6PnUKzQVnXABJBP1WZrD
	 E5Ydw1TlRyihgNc4uw9K6E1r7s99YbjHn5+Mb+HN5hs70gdKIQjUte/KtWeCLVtga7pd9
	 xCb+X9bewsv1Yc3RPlfDn6kH9KpVWq+8KYA7SWRUDA0vsTx6jkcnKb5Bqk1fyDO8Ofhf1
	 i04c4stJCMGlRLEfWZnF+C7aFSppI4EYj3B4I9PVykzfy9IICBIEn/xN9eWrEqPtsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
	b=eHtb3BWitx+sO0cG4Tjew3TC+PEp5t9lZXDv/30ojeV/YAtjkVH0o+FeR3RgEwrDLSil
	 iZ9AxgX04T+aam7VOnNUVtp8wBVmQsqQ4WIgsnYmmMVp9/OqM2ojAIH7sYvNFFJRJhNxW
	 9dqGa9dIstkvSxuWOPamjcmgaFFI7uHldS5ShjtLV0W10F0/NQFG7Mjr0qvEROeJmvYHo
	 +LjQvgV/JatRLMuCJitmrVNBWL8/4nWadvyiGY6CokZAcDLCrD8gcvLSVAVOvt14UOIG2
	 OEY6SuLRBZ6YGu3D3RTKgNckMlMw1KZHHl6o2UkUtDWtBgwZGEeRwYU8I6eBf2VIJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03638606A6A7
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03638606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2721945a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730353; x=1797335153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=o31c1DzSmH3Y/F/hV3Yl2umpZnA8S37Q+jra0B264MQbxzGbBHtYyn938ejzYox7aU
         fMijixm+U9aaqqDLhss89hg6HQK9Tumm+cYToBxKqQboI9ouB1fMj9mHgXyVeYMaBuqa
         W9/QSlIbwPh7+KRXiKNOdw3bvdU66TZpcIQzVf/DHvzPykL1e5fWnYSIIcMsEIo0J4qj
         fhojhoirYMznfocaJQXGVNr6twCIZ8s9G2T+0rhsP+Mcu/jlPhbuTxqNFtpGxu2WTSZ+
         SvxrsbO75Itq9oaWfnZDLhesniskZERQVj30v/wRv35DB+6P37aWXHoF+Oi5vLe4pN6R
         nC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730353; x=1797335153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=iQFLZMrtNE4H9h+39+oxufcJ8CCf9Hf5l7NG7/9WtpH2/Z9uhqetJVntC4R4JWFjbD
         RfX4xhHxt46GZtxY43Uh3bVEc1mZuXbgExYNVkcj4oX2QZVGa3TtSvfDr43+88ptnT9s
         vykTTJ1rz852VO+7voHzT0oZpZeHfRaLR7VXLrfSGL/Ub0wn4Hik+JE8EwTG3E4A5e9z
         KEoAbwWU2lQd3tSQ34YTw+/I/aJRp10S1HQ47ZwAHeDxQcrL2BN1S3O/xNbgWWZLt+76
         uzruC7UU23PVMY7l9zCMkwmeAD3AR7Au6N6QZniX5S4NP0DLTsy2frI9P0mnCAbEuwmT
         dCjw==
X-Forwarded-Encrypted: i=1; AL+hErHCLpv8qqRRuowPrKB/75cLCgsNHmR/ONrPhLUCOqaGkZ3GbW5JGNFnV4U18/bo6y9EZvXPzE3g11Z43fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6Q8cPrZEvgy/6YlQxvtd6s460EvU4/B7DEsH2ZJCp7xxbyj7
	6MAP0CWVUwiuSiVKrW0+Jh+6xgOd3pIQKclguCX3W+xnk+Z9lrUKgjJ4
X-Gm-Gg: AZFdTZcM1aXB3qobgK4MrFTnCr2XPB+VNIMoM6PKGC1OL5ek2WlPJ+GLNH6SJsL2pX4
	CpHs15wJqxhomjwP/HfS823zkc9czCs+HRDNB9Yn7HxP/frJ64Ai6XMeHqtGOC/V17ypCNav+ma
	Nb+UcYoM6JLcDUwifr1wB/vxbuftO77RaBPcN8Qcr+NNhQUW8fpU0/vdTwmjFa+QFJqqjP94XPf
	tKMmBivtU3EcDAH+LUj3doDt3TO5Tt3dudZcqssx2Xx886X8te7VnkKRrzQiFNS6gg0Y0AREHa7
	ImfiVa/gB9X/zgYwSxkomDbv09MpjBs74ajLnCV4z9uRPnVWyW4DyODW4SzKPua/PyJtbBFawVK
	Tf8U07Ka3A0z8Jb0jL8EcOq6Ihx2kmx4BEaVtvj06oC0DuIBaE+qZPMTkhc1I1D/WdVTfERy8bc
	MNZPkDB4ys0+eo16SIA7i8/1prqxmtK/iaEeu+WH9ox2Zq0x2mWRCVICtcNgwRp4roRbh93vsO9
	TN/WNqG2TTgfJRn47qvTzfECk7toWvN/GMgz1xnnvH6iPdLHTmgtFnMcsIHkkd61vlerAkqkZI/
	ZsozYRrHd7sj2KQ1j+bUfQuCAv+9bYl0EKmBTJ7FpAv5CsHh5eYiqPNyMYHEw78wfaB7h0E=
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7203312a91.37.1796730353339;
        Tue, 08 Dec 2026 03:45:53 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:45:52 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 1/5] tracing: Add lock-free stackmap for stack trace deduplication
Date: Tue,  8 Dec 2026 19:45:19 +0800
Message-Id: <20261208114521.1085474-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255723@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-2-lipengfei28@xiaomi.com> <sashiko-outbox-255723@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 04:21:24 +0000, sashiko-bot@kernel.org wrote:
> Can updating val->ref_count on every lookup hit cause cacheline bouncing
> and atomic contention on hot stacks?

Yes, a hit on a stack shared by several CPUs writes the same cacheline.
The cost is only there with options/stackmap set, and ref is the exact
count shown in stack_map.

-- Pengfei
