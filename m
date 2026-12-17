Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499754;
	b=PHwM1xiM9RdVkQ7gFJNra9F8kvxhW2u5wsBpP3pRQocYxCSNziMIAP0fkXWHAR6R9kQe
	 /Lg/uYCOvPj29IX20NEEuK+hWD9szV+WuS4D9SKZbgmGuRQdj9NmVS6FB4iBj3O3bqaXm
	 ZZ34tuOVIwiJDL5Rd0n4ZiI/GAG8+HSZiEYI7Tsa6UOrBogQfsFje7+97+JyPuSbFxDfw
	 Bqo4CZuTRSnijW5qw5IaB4XRnO3sR/IK/vLD81m5jum3bVPFGGTgQRrNSD1bO7BYqTqDa
	 u4LMnZOmC8LLhXdrZEDEhO280qHQ8V6MLtmIjHAE9tCqMhDtGp8pLofPXtOjXrizs1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lUAd2vxL+B6sbqhereTdxGBPKDbE2Sv3Ehg7l2ePsKU=;
	b=TXkwOUWujU8OysWW/dspZW3Zzwff+VszaqGkI5NFcz0OLxaZnGeLsfy0mTnGm//iDHl+
	 TTQGxIX8+9kSho5/GW17C5WbY6LA/WPfMXQOMUWwggSJSH2sqGyr7Z9Zqyo4ZB96zYO7R
	 Gc7Dpvsud7D1uYlAV6g8Qa9IJv5HO/0qpp2GmL+1X3IHrRIcH1X2Nk5WOMXefHOQEUTGR
	 GTyVKarjgEe6K16KvgxWLvBnSw+eYgymjFrE6HUt0ryBjNA4/gaacOl0qWKbBKXwzr/nz
	 e6w6ADiqgqhgEwbEj2cSSjfqyezvWoFOMvCnv98+4RlMDuDoa6Q9IIq6ov/gZpqdkSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbeDdTei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EAB606A6A1
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EAB606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbeDdTei
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so100822166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499753; cv=none;
        d=google.com; s=arc-20260327;
        b=e9D3CbxhR3vKmVkIIeDpIDpCgCsTeVDQcUczTtYEqEYLE9tdqQMPpnvwzmpyLe4X6u
         R0VAU5MzRM0ICHHmMnm3PwvREUaiJXvcO39AS2S6T0zc9IBKgBC6uLEal2ymD+cSND+0
         fPkwgCvVbu1HjsVq4HXzFbFCxrzF8Wi+2SptwOOZZ33vNkyN0uPmLq5UQz1G+a2O7DPG
         88VB/rs8kONATCoc7eUiaafqzJaeuroHptIp391NG3O5p1UgilboklXl81dbrbeHVTBi
         wpFUrYkhSP3/obJqTH42NzXNAppmkLbrkcnI0aK5jHIiDeB6TxBAMuxad0Fg4y1fm1Gk
         o89A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=lUAd2vxL+B6sbqhereTdxGBPKDbE2Sv3Ehg7l2ePsKU=;
        fh=47frQD11dfgEMwTDI6MJoGRhX6SxxikrogIdNROzTms=;
        b=KY7AYt39pl2++4DfyXMKAt/u++veDIfLznhQMtvxlmHNTrxutH4mqYG9YLcsi/10Fp
         BYKkdZn35YuNHbOUzbJ8zuLHWDncqOudjIB1ieN0+DJ6Yk14DgyLI38sM+8RQLQ3Yvi+
         ADNIxzXS06JMhqxdNvWXwFQ6unStLdkAiceIxsSIu7+yK4vnmnI8MrKexwPwfPkDxsD6
         auJZks+UMyFpAqEBBbcFcsDnQEMFXBtE6KvnhVGEZ1/+dOY5D5hhc3UnKVISKmsquBh9
         IWcoNfLxh7l87uC1O0lJVFHNTWZEd2+tZtdWk0IdoNoQq43ibTK5vLouWTtpUDW2vjl5
         LQvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499753; x=1798104553; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUAd2vxL+B6sbqhereTdxGBPKDbE2Sv3Ehg7l2ePsKU=;
        b=ZbeDdTeiCVmcD3uLclhrUOm8ZlI65AiqP/uFcOYGb/qRuTGGaoBT+Jk5vfGlrrnc13
         ZKAc0dysV5df3jMKFTkrHBrR7+TKWTyNnFnVEH6aiPWlTzqRjPDTPrud4ZTlIqAHQVdq
         9fM43PLHV71AI5VZuV2zVpSOqU5C5qJzihalWIPK8P4pekVtPeVsc6BfLg9B+Rtje7RT
         alsoaUdsPRbcFCV/cIi0DQixpiLvQjagRtQOEdxCVtpTGTRcSXayuykOmdDu3QWERcFK
         HPFKh/SElrQKUUyAhtt+3lZp+IDp/35645dvD8aQKC/CHOyVgeS2EF66oXgsYUMvc/Ub
         CbBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499753; x=1798104553;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUAd2vxL+B6sbqhereTdxGBPKDbE2Sv3Ehg7l2ePsKU=;
        b=Wxr6HpBomxTdnWEQyaL8XAsf8jmEy1plxzjRQ+NfdRB/Fjf94rTHlBqpUdzVQ4J3fR
         Uq97OE1vS1ajIjtbXuIIx06G3qQyJkedKLYEk+R6FDVMSCWo41PP6J2APOD820iAnt6d
         CUg+zNKsryLjLOnWuB/n+DSNvSQI51mdgPX39YK0X67xwCYgYCbve6dw8wAP3fIR66kC
         c2O5A8qHOxLr90Uu52etNkJkI+uNhF5kGQ7cJ8KUDSLXqoUDaZJhqWrVy2GSn3YJ49wt
         3r7cgq1+EsSptErX+wR0eavQfzxEAqd32E21wWTONLEqwbQdXM87AAwxshmoXUPLKh5+
         SRfQ==
X-Forwarded-Encrypted: i=1; AL+hErFsUOp5LdJEV21AdxLC+BWsHWzj2fMecboZDN9uRuZNBZvWXaQ3sdgJTfPWiOjycpn/HdZXvQIy+jDNWV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWJfXVLBLaYv3OOmeahdoiIUvAgHWxB1Uep0TNBH3w+RB1r5jH
	IJIR3DvNMourha/A3ufHp/ZKQzr/uLQsUYT1aUFLBqU3MS4c4Jt3bRnPcfIN3JafazRk8Ak5Lm/
	2hca453phlJMhaGZ9cvH1jx9hwiEYfnQxXg==
X-Gm-Gg: AZFdTZeF6UlT1/zJt0CQFj64Jz0ldsSYqBBUoWbpoR7OTy0u8sGR37kx2JB+rrThWz1
	lbkLFQZ6CZ1++vZerNK9+aKcvoBKwbSScY9G1v//Yz2ixyvqhkgJsd5nWX4YUIfIgIAHlYMNpii
	F+7Tte1gWMeeWX38OMrR008MN8SGH3pNzVIPI2Fg8fvf4fGOVqZrILq43INmrYGb39hqFh+Oc8T
	jySEVwcJb275J9lwhBV/1WVa0i4sxjbZ7QbuT4IRu5uc9MxGdzwdrCLChiF4xBYUPbUWstEkn8K
	5o0RRqxUMS49mGE6/vV7B0AX7/GtI3xFTNkg0ZKT7lZO0mAcK3kwXxh4JdZ1yX6V3JOC13fS3P4
	ETQ2vfDSP4URKhyeAFdC1lifWvm6eYs1ATPe4tRbht/0TjtA4V8goIgZY+qwbicFHhm4bNgwvfW
	/E2YPXYFNWX7EzJWEk2pJqoB+JmZ4ayFquZqMCe/Y9U9I3LwZ3GmvsFwjMI6jjvII8lrnwNefbo
	HmZvBuY6JXeINm7C6iGHoZc
X-Received: by 2002:a17:907:3d09:b0:c52:56c8:5245 with SMTP id
 a640c23a62f3a-c56a3851232mr74595266b.34.1797499752523; Thu, 17 Dec 2026
 01:29:12 -0800 (PST)
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 01:29:11 -0800
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 01:28:51 -0800
From: Wessel Pannebakker <w.pannebakker@gmail.com>
In-Reply-To: <20261217051716.c254f1-kees@kernel.org>
References: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
 <20261217051716.c254f1-kees@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:29:11 -0800
X-Gm-Features: Aa3M54oJ4uJx_BOlKNhWz1qv7KUIk3zwZzgsUuwQ0ByDnV8I4c-6lyHM-gfMebk
Message-ID: <CAMsnJWyouWz8Q=f9-3XnJqWnhpjE8GswwtfQWOF25YZu0Fcs8Q@mail.gmail.com>
Subject: Re: seccomp: RECV -EFAULT rollback can undo a concurrent SEND and
 re-deliver a replied notification
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Andrea Parri <parri.andrea@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kees,

Thanks for the review, the extra analysis on
SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV and plain ADDFD, and for writing
a proper deterministic selftest with userfaultfd + SCHED_FIFO -- much
cleaner than my SCHED_IDLE/busy-loop reproducer.

Using a flag on the notification for plain ADDFD instead of reworking
the state machine makes a lot of sense and keeps the fix minimal and
easy to backport.

I had sent an initial [PATCH] in reply to Bradley's message earlier, but
Gmail's web composer mangled the diff tabs/wrapping and the From: name.
I'll send a clean standalone [PATCH v2] shortly via plain text with my
Signed-off-by and the exact Fixes/Cc tags you asked for, so you can
layer the ADDFD fix and selftest on top.

Thanks,
Wessel
