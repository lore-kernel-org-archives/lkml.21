Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394986;
	b=zRlZvvxUp13UloNDvxu8s6wri0Ysy/oErlqY5QGpXNXfQorQOuHjuvnx9oElBjbpT7D8
	 QAFyriLW2B3pTxIPyyunXqSrymXf6zphBTWpPKIAP3peVNOxZ5lGcoXwggxs7fJOsYadZ
	 Htp2UtJZyLvl8MlKLq55E12d5rDoxRzRreVj1ZvOvQtUrfWBmbCs0mEnce4IHICNkI8dC
	 iSbjK2dTFeTizHGW90qExvNY74PIlKwmXn2L6jOmuH63ySDGAFYBFLUnbWwoAO6BIVhTs
	 V7bVOCRY6SDtJWbPIXCsYrYnAdZZn4cxH20BNBgsIUbmGiP+t0wlxnTJSU6073tXSnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
	b=chakdeXtEWNe3rhjwWsXdj6J6sIqrhgvqF1nYJXwCMeFQpsCj2sI5Nf7JRbsM8TSeTiw
	 y7pXmxbjjwTkU8CTZQrm5DrZJOKgFvRhys2OmZaDCBP9HnZ7gY86uwyCyigIMsYI9P4rb
	 B+ZViw3L4DFx9tUilM8aYyRQ3WC77w6dmpdGrTznqMvLtJPxkMhChSDfkbGW3lhzEP6I/
	 /4cXiU8Umqf15dwbIaqQkgZJZGMfJJbGezzxAkgSoA6MihW/XxUKtFxsNVMJAw+ty5kCM
	 Bt1VSvkxVsl1hpY4SxA0+07RUmeQliYS+iIlF3RZZoPb9VjkcAu+Am821zFfaISMbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=EgMXfp79;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6E6606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=EgMXfp79
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71bb0f27587so516494eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796394985; x=1796999785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=EgMXfp79ZAaP7Ix9uHzl1e56bkql3Oh+GAEdv1KjTO9cg0buBNVv38t/zDoqtQZAyt
         cAxb8zCmotfQJUX8cNxV7ZtVSyehMtwBRL9YISlM482eAApnVhiG7UFs4Vn15jQmrzXs
         /fJsbF0J1Nmf5poDFrLJYX8XQUdK3YmW0L2Lw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394985; x=1796999785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=QmCdEzjRwLsovbm7ukC56/bkXCon8jp19/FCSurj8Wa0hUlCUWFAVn0S0sB8gc8HIj
         onbU6EJRMJMzRzrtCU1qfdBCBzwd0WPssSSM9KOfCewWxNoJpmT/MCuVkJhZXK3nb/ez
         ZlhrZ4KdqLGc0/VxLXNJmGzMqkPR876E5jVIM9GOPieEDLlQFFqqWc4liqH1CK1vNdOs
         komLtwNQ5RhQzBzP0mcTzyxI923OYY1iob410aLIgg682sn0ztJunGwglaiUvVpExnzN
         kfPJKftcyxDOhGg7ue2E5xIE/MP9oAzv0vLZLWL9r4g2sI3km5SwAfM+fGWUJSGjubcH
         QaAw==
X-Forwarded-Encrypted: i=1; AL+hErHWMbEvzxD7U/mZsYp9A1xR+LMgorOzb3feAP7W8m4/TGaPu7FEUQGP/4um8O75JuX25Bn0MyI3yeSzrTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jyVhbgDRgulv7ITguwIKpDPBvGkvnG06tRkvvbgEMfZfS0tbW
	86tV9zeDew8JokwcUJ2lEHql00xnLNEM7cQYtq38mh12lM7lr2MHnLC4g4gD5t9wuiM=
X-Gm-Gg: AZFdTZeUGHmZhKoEV/74lOqWgJn4GDjTSGANeH+U0zd6M7MNVeMlp9cGt0C03FgimxL
	2l9b/Z3J872ed0xsGpWzR1m1mB5t1fuZ/lzKL6INuZaIuJpP4Z2/56XqTCBidkV4dkYBQOyaC6E
	NYv6gaQqel2Ljmg4Z2dfOvzc73w2qO2/RTZUDGyNOOjihSFislEv42gYleOY1BC4qLefyZX/e5e
	O4J54wqku+FnDomyaJrDTer+3aqw98lr1CPtRWqfUHtWyoANK/FYPRpYD0USvd/MAwywSu8bXtv
	3xl+dFtDvGB1oCQig2kkozILsdtZEA0ZwWq6vlt4zoed8nl+zJUc+QRhlL2b9PfVnytw90lIyEq
	/mWaafD/80HrYC2Bm7X4W37fay8J+1lvAUv52NTseTqHuiAbM0M4JRzm97TwUb9yhGccAgEpkrf
	eeU3bRmdZU/XojdwIwZ/TmwZmsqzENW/5LszfxL2LD/Abers3pnyr+QAR1diAoyLouGIE7Fyj+8
	yB1fifi5+F1VMtd4QSju2evA8tObJ6yEVhm4OS8BPdd/IcnhDitdkhtbtLTlRpEeFZkShLqDYgH
	hMsekGOp38NX9Ye+e7UDrt5HnppHXiNllmJQWomRYVR5bODk3i7lO8kraFJDatpVmVHc0SCcFRC
	vC4j7s7ASzQe+
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139;
        Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com,
	ddrake@baylibre.com,
	royalnet026@gmail.com,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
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

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
