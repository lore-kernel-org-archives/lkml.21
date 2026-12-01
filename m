Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118807;
	b=BMm/VXb33IqdVMscgEYcuEvTnw4XIHylkTyJ8UedKEgRnEZEnm8vfKlN8bntD+vwNw0N
	 4RNuyR0TNJ8rxO0JSeLAnKzZhPbYyqFTaoaRXRt3/8l9d0e2EiBxG774Jf4IZBi7RFaMl
	 G2LCuxkYRZ1eynr6dCWc5FZQKMiRr4Xkb1drAoc+Bu1Ru+3u1CHPt3I+j6elPCo6+8u7B
	 F4Aj74syR2Aan3oqud94oULQxg8ZqjpD1C3NeX/ANQ47jxsFdffyWIMEFYSZ8b47M10NT
	 KL1XOWFYkv3cNC5g7UeSW/0X7k8LaXuweFaPZm2m+8SUetUyLl1HFTMDDAPQr03Vclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
	b=hwLPK/kdMd1J4xk9r2HEHTMeieQIzHSUo/98TQmZSfbWE6NNc3NdlmfFc+kDaJ9Y4/Jx
	 O9ZuXsJPS/9bF+3YVzLDdBcERqPg37E8CUdibN/0eaVkDkdfOW+mZVSfxslpySd6V2Cdx
	 3ZQ7Cj5U8g3SBiG5rPKg5Ar5CfFHYBUKLWEKP8up/D2S6ogCT7ypBrlL3IODwCq08Ky/l
	 9fM8n/alx8kwJWbnhq6Hk1wxQOlfrOLkJo1QNMZvbpW9TCIvJIAY+tacNL165Fn6zkrzL
	 oyDTY7DbvYpwe1rYCEHa1h63GQ13odn+TEzI16SYBo2YuQMrJaohZUVjG+DD9NzrTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UIV3lPvl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A9F606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A9F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UIV3lPvl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1292765e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796118805; x=1796723605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
        b=UIV3lPvl0aKh2UcVwOkqxrGoBV/3wjJ5wvmWL5Srfp4nnvVec3OP+6QHyexpRVJ7nP
         4ub45obHcMg6M5i6+Tfk8eX9fSPNzKps3QrQ4fz2HbywgllIq+iEZCGmisG1B/JSiC1R
         NP4SE+bjKr/0L3xFSPwlopph2M8n6OcM3lxzCYPyJPWBjqDi96VAiXcRSP2zh+u/qCcf
         g4N+w143KUnJjZZziIBYeYLwf7stwyKDLe8oFi4cBUpmNHW5ExzwzxSmpw/IcHpKTidz
         58Ldc91RGeZnlq29FaDKN938PHJ4oi5CTnqiuuOBocqH2gxiJhds76+7thmBoEVxZGgs
         DBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118805; x=1796723605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
        b=wcCA027gny3w/WEtTFgaGVZpQ2GbxhmLQOmkG7f5/1wPDuz1GkM9Bu1WRiyzG7cfiX
         9iH8qSNwPHDGPaoefVKxmo/Pv9k4Oq/IVBgpr4egsptM68BLs/Qz56OU9sp12DUj40UL
         Ibrm15740F5pennNVOfmmJvxpBTK85Yo8C3WxilpRV1G69mi6YSlEgGRN7L3pMU/Dksw
         CGndOXfnfgPavSRg5qyy3J0NodLTchIDbyegffgnESJOdObgIJU39BXKhXuS6LvawIVB
         T1OFcy7EbQSJ1QPF3K7hCItcYvQIPEZMbwAX9c8l+Yg0kXtQH1SIBd09vCT18bqcrl3G
         BYxQ==
X-Forwarded-Encrypted: i=1; AL+hErHiO8BvfEGWJ1ciyNkS60ZH5LQZQMMbyuU0CSeNQ2k9zzOBnE46B2H1T/wSgR714u0QbNdU8LFf8k9hlHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TiRCGO2IBzijofTmpuOSBc3cKWDG71ZOi9OriciZQcqfcfJ9Q
	n2CTRbAc+A8JsguIolXKg1MdWsaDiGlle+wZj/feL3bFU1OLVQvgoiZhxHr71i9kPeY=
X-Gm-Gg: AZFdTZfAaHOzm6bXEyL12lfCISNog5VLjpLpP826NRs5P/J569ZaEFjWnVaaLzoxpwr
	R6f/JpTmu+gZzynDInkYl8x3IMOcaVT/wfpucWj64P10pACuNEgTY4msYdODeX3U//syC4MQXen
	bYtq34XFy7jAwq1hlRMnJfFvfSZ2TaxbCREt0g1fp/CdyQ25+u4zMHBK00bLY3J0qIctiwRUVjF
	YT+Bs6cEEc0DLDYp2Zb4BUQpFolqInY8QriY0eusD8kiVai8MqzwDKyTlEMcPNFPKR4I79XbRCR
	ie42eu24IC/GKT0B2V5xc2ziSaBtGpbwFmtHRy8WRW5fyUDB/+2PYR2w0ZanFiauLs/krHq1elF
	wM4RK0ePebSazAh0YKEWFc2Q8V3jzFq83OejTYRMhoN2J8AbJPqA8iwus9HDuVUmuUkE9YV1ZF9
	qhorLtVJtpjZqNPfguciMFYUfYIIQRDV+B8NPV9B384feO5f0Nis9Ueo5PS0vR7xOM573n9PYWn
	76Yfw52ZYEIQSretnGqsOF15p8m8vH/ywPkJAUKccUTh7oeijG0Q8osS/nkmcnnzJz3WWwLXq/3
	9u5KOFq+fO+QqJQ6HbBKPumpdPBEPL4=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr237708305e9.21.1796118805513;
        Tue, 01 Dec 2026 01:53:25 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm937572625e9.6.2026.12.01.01.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:53:25 -0800 (PST)
Date: Tue, 1 Dec 2026 10:53:23 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com,
	song@kernel.org, live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] livepatch: clear internal flags at init
Message-ID: <aw6ZE0nLOqIszNfg@pathway.suse.cz>
References: <20261123024000.15130-1-laoar.shao@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123024000.15130-1-laoar.shao@gmail.com>

On Mon 2026-11-23 10:40:00, Yafang Shao wrote:
> func->nop and obj->dynamic are internal flags. However, a patch module can
> set them in its static initializer and nothing validates that. The release
> path uses them to decide whether kfree() has to be called, so with such a
> patch the kernel ends up calling kfree() on memory it does not own.
> 
> Explicitly clear these flags during init to avoid that.
> 
> Suggested-by: Miroslav Benes <mbenes@suse.cz>
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

JFYI, the patch has been committed into livepatching.git,
branch for-7.5/trivial.

Best Regards,
Petr
