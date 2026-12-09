Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847565;
	b=2vYBL45vM5Q6ol6+wccQMpC1R6nJr9VUmAvNef0DyitKONA5GEG/NV/supWz0a7RPpYW
	 iXquOu53LOes/ZFuxZRIIWU8tJySWhAYu3SbbJ5pXiSMrLSK0mpgJVtCC+AkwAtVesbrU
	 Zpc4r3/jYQLS0zgU4sK8m1ycEPH28bEUCkqoPS0yCNjJosjv7IjzII2hisa2v6qyJSQ0f
	 hzPKw9Z+xNODhOlEHVCRj5TsJZjvZ4unJO0jvMp4s5to0JCPetXL5BcHoM1JSzjfj8s3x
	 myx8IJ9RTNOOm8exL95k8xu1J/4vvcOZVhtj0OLjWxqztfibKX1XN2izDvSCSu12UyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
	b=oE+1qc1xr/0r3NgucOSR+w0uoTsB4Xw5ybNjlgYcExmOb9gYiDO16HvZTNdx9wbIKEyP
	 oxIqyRRiaIF930yn3L2V46oa9VQ9nxLoLex5VSDekHKWFGmPfAF+XIN34rr4AWVMx1BKE
	 kY+rmLBl9u0d5jOb8oLYa33XomV4bZf+eCvDBWXmAdBEjpTTEsPdLjZBE02nDHnFy2PRR
	 hdcfSNmvP4CoRQ2lSw+r2qsMeRCryjGRqttFcn2dHNNlks3R+gqjN8Ghl40BzS1O6XKXu
	 IN6rRNmVn3vKqp45XShabrRlbio4PIDwAuzUzEcEieFs/tUCxidNVRsEiC5mVyDdGFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF668606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF668606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f402a5e13bso7174895ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847564; cv=none;
        d=google.com; s=arc-20260327;
        b=j9VYeIbafvWopVqfnaUxf+Rf3waLN1zlA9v9bubDoWrqJfN3+ObjsWDBSIGktrukbD
         IjlqDqcOeyO3747+OVaDAyuMM5ruP9G6dHU9qEn0djy8q0l62mxhib+OLCFZlIZagFEs
         Ew2W/Ol6hAoB+vENbXrBuYDxQWV5adccCE7M6GXI0/PTy2wWDJ/3J2ix7F9e4x0hXo14
         qLFlyFnr+h+262nVehijnl1KATautixaWVx2mOFQhNkxRwKcHmpc1CdrDWCQb4AtYija
         SnV0Hpx7GWetOuLLP/DsucNP0v/UAJCxcrMpfLNQMmlY33+wSHG3ehJ0KFjHIvfcdvpi
         vtWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        fh=0/6hdNvL84reHVpUDhx7EuAR3qF0FynsCqzZ5ZP6a/Q=;
        b=PpP/rePGPtPGYxCCXe5shmEgoHVsJHkvrENYHMX0yXIeSPJIrr7GrkEblXupr8f980
         KA/HeZgB3IUElJ8OJMg+5X+rC9jzzr964Zi4drs42h0Dx1lIFijtMkZSxQSz4u5kQcF5
         23Et1+yW08ewhkowLV6X8x6brENu27w3aE6t1+Gqy/iBuXiBYfdIyngc6v/8Tzk4whdZ
         J6loVMDvZxxt8d7LdpVmen0WSQMW+N/Pr+sh7uAUUKxi75SRu2ESq5vIxXoxANwPqi5X
         Qp9oBADVVql06r/D9sajtNOSDlzncxuPIRoZFci1t3j00byrRBlE16tJU5p0bElwp2f4
         tTkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847564; x=1797452364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=c473jT5p2pZYiFYPOD6S2S8sPcjDgrk8cQ19LfkZYipTsYV/5OpiMg/bVK9ZwK6rHR
         K+B5m5drkDv22bhW6y9UEeYAPGbeNpju7JeW7TQbcwotJuBfh9HCStaddfWD4bU3VZIa
         yJQkmZaIYb2zYsUBIzg9+ZbbArWGy7qPvgDRAKlj8brT7RloAolxZuCEBjv7NwjzQwC3
         ozNhGhJAiyyIdL8QCwevWRquCL8EuMLJzlrbRyY8zokLDjz9h7zcodd/N2OoNE5P/S1y
         hMzRbJAMK8R0FiR2UfxiE4GEYfpgHtVct1eaX2QPOfMmYnJQQU6v9/4qYtwKY7MmsgBE
         VZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847564; x=1797452364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=CkhinzDNMTHCBYgx3OW7zi3ESjQmh/3bSlLpUj1ji0O0P0VaDJEuRkpJzs53sqmRlA
         5E6dCXjw14dIqP0xLcnYdZ3HU3F8fJZVLMUzw2UGZSfU3NJbRG2h3AJZhKeeBQ207paY
         oXVj5d2ayDSllld89R7Ake8wNe/kOtr8ckNiopUsSJEOFe3uhYDyu4y0af+ABzM3gICJ
         hOnpncgzgX0A7xX5S8CRcbGWQjj52ljPw3n8dxv8zZ6DZidGTihP8UCqOsF3rv2YuieX
         g+XY3QjEH3KjAMcfaHDfX83O3UiYxQrKPh5YfcLhYYNWTbCYzQjMeu19TcwG9wKSkoO0
         sFnA==
X-Forwarded-Encrypted: i=1; AL+hErGzMZxBSUcLrqwzF9PVd0Ay6hADz5rxO3AN8l0MXJ75K4xZb8TcG1BO4TFrtOM0t/A3WZOVhrfWMYMCpsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZTcJB1aUbtYzD6U8kVXvzr/E3vHnL+r2POryU2H2nh9DFieCk
	Mz3Bk4LvgdukLJno0F9TUUkGYRdzqxuN/TBuumC8bT+kxYpETAShKQ9HrKoxsm3lGVRHno3+x9L
	35X6vpwAoZJrhNEIId1gnnugyUwQWk4M4qlgo6mCT
X-Gm-Gg: AZFdTZcpW9Ll/QfUEsqnYdWtz91vXVl9X6Aonp77uohRUtP5+CF10j5Ah9Wae1yRhS6
	OVm6MnnJiPcIC2yC+2QZ5Q83KIOv4Au/Trc4Jq4gM9Ipnk2UYX1WNJDH19lU9Un5FxsycutoLna
	a0X1VbcFXMqSlfXQ5QtbC+lT4blJup4Ie2LNi5F3Oru/E8K1DK/QaXl9bwvOTAGqRTPfbNyaKJY
	SgwFtD3oa2zEUiV+Uu+uZLiUFH+uOhWAh1+83GHLPnt/cN/Duy/5VItTJsaR4qU8TBtU4Wv+siy
	1QP71ZmmM1oNNFftUksnMDhND5nCuJAZJgySH4OfmAp1P16BC9etsVYSLbiO/nOQG1Ie/8SJKVL
	DOWFy0H6/+/Xhui8vP8UcJpH8VzOnhOzBI56fEPNDkCnxlF2GaLD2ipuJ61/a1QE81CmJ
X-Received: by 2002:a17:902:f60b:b0:2f0:6576:2815 with SMTP id
 d9443c01a7336-2f42c34b922mr38269465ad.1.1796847564184; Wed, 09 Dec 2026
 12:19:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-5-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-5-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:19:12 -0500
X-Gm-Features: Aa3M54p2l8WDMy-AuAmfthS4_gazSOfs3anQSDo6sKOTBkN8pF5jp6qcJOFL_xQ
Message-ID: <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> The type, the u.reason union member and the audit formatting case are now
> dead, so drop them.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/lsm_audit.h | 2 --
>  security/lsm_audit.c      | 4 ----
>  2 files changed, 6 deletions(-)

This looks fine to me, and we can probably merge this regardless of
the other patches in the patchset, would you like me to take this via
the LSM tree now, or would you prefer to take it via the Lockdown
tree?

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
