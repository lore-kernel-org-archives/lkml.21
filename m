Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494659;
	b=cE/kI9BSMzQTM/ShCs1fwF3rHNoJNRLFqPFBKbVNAYkERi7lhnk/swbaOkEt61xbMM2+
	 y2oo3BTpgB1nRyGygE2nASdI1lL/MlmgUFe+ik85s9VWCYbxxr6V/RwxowJmp9uLUBNhf
	 XJFyzj6emXFp6jUtQy15RtYzLygDVt8DtDR/bpFWidAENS21tOYkxZGAZGelzR5tz8FCG
	 yjJA6D8uNVaoF3CpAacDb3hh92ypRO5R1Mh0Km/rAqeHpwQZEDqkx8bKnHzmcIODNvKZK
	 3dEHcZXkcog7kQLqAd+1UsowebssFQyr1pVZ2J0Aci8IB/3ZWfwr+1Z32o9THk3BqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
	b=PPpr/sPSjCf17JMdQIvOdK4HBnF9lJ+d7J/XJaOtzxJevSiMkiw7FJ5qcg/b6KfPfx5W
	 mRD1q7K3Sp/4lA07UXPts3bmF1GQATJNkXzUZYEnAeWIiR7Lplh2DG4DBXoudf1gL1uak
	 aPfiPssqz3Lsi3KDPcWKK8nVwbP4MjC41mwwqxAPvpdyQlQj+W3Y4yHorUUtY6YAmFbpR
	 StI7h6iRGnXcsiSK4/LLgQukF95oJTBb4aWrSUOhkdKZBT9Uqn5D3L6uUBwNlikHWEXHL
	 AP+lG/rML7qTRTA1G/hU69U0IAddt2QuM8FENfNa5ia4a8AJPPLWMZlR8GbpYEHKiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt5NU0gS;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AA8606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AA8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt5NU0gS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so470952c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494658; x=1798099458; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
        b=tt5NU0gSAK9UDfikbCm9BDuddE7hq1sZsZH/LMZpRavzUQlYPkhyRiYwOMR/w+k8Yj
         B6pg66ng0Bdw/cTd5LouOP5QK+Yz3PW//lnhKGltimd86HJuluYk1u43f/K9RQpy6C7E
         q/Lx+rwEQ+A4e8Y6fPIX1NwQzaYmrTelp5v0k0aoxue8fleqOvAbMLxjT8QOH54qrl6t
         ar2y0GrpuxRed/uQhfCRx9FbrVN15KDpTr+MCfxjTZZkFFowT+D31GrK+HoPwhUeq7WP
         wbSQ3UAOO4NKzPa7XFGiEpv5rcMiXUE2Y/fW4cA+waWWosc+1B8FalsfvsWLGkiq6uvG
         E8MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494658; x=1798099458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD1RHxDSB9AppBxv41RM0sCUYOypPu/cv9gJexSWX9M=;
        b=JN8MLqjIl6Oy9Q1B1oqRbf1z147wdA66jkhbw0qJH2llhPAbYSQw+4FeoRYtjPilBe
         zxZyddnVysPAeSoJKZNDhKOuD4ayEOAjV7pQo7kVvAx+PrzSnzkMMBfHbIcZRbfigZUX
         wQMUInrvIvdg6Km3hL/Iz9PS3p7aSYQTSGX1aT7KFPOs+qdMYkYCt0PCA3jg4olHJ0w+
         qf5w5GWvVmwGsAkL+s7KF75k5hIG2fwa8+60kbsTBTmz05C82NztTDnjuqz6/MM/l/jr
         FAWQ68HKwtJUhBjC+NUvtyczjJKjQPJil6s1zqVWoaTKhBe0Qmd72oRRWqqLULpCFgNa
         eP6Q==
X-Forwarded-Encrypted: i=1; AL+hErFZ3hd9QQGMZXsxBZ1ULsiLSqpffY0oKgg/04QweCPHPMIcQEjN0tiLzvGXURD5/t8X7sZ2jfafowJy1xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYXK7BsIlukC7/xKZ0x+1SoU377evk0dSUPqfyfSHeAXjdDeBs
	zHD5xs1qJWoErHR82lHU5+pna2izynM1I/q2gttBlr9bI/ch/VeRuRMn
X-Gm-Gg: AZFdTZeBkc9czfxquI6tNyXVkgnc+hwx/QHn9biCLI3ltdx/10h8UYfYybK1toe8LNR
	ZXT1+kB4NU0P0IlSUC7A9an+hLkMjcyuQMuRGnWTVs4jVfJqxla5gQm6ZZcAbkPNcPx57PeR1PS
	tMI3JkfpzTMCUlHhE6K2SbbwgSEx3HuP/HfXPLETguRgQl/RqP/mgZ2EBy9eKlVYdfCyQYGr89V
	tPSSSPYMMaeJ6ACE9HgOzBJVsCHnClOJCMFRrOyhXhM50nHln473CQgjizZUFhHR4aWGHT0W5rY
	x14g59FYpqqFy3ExUINYKxPZvq71t4ZVv87LxW8o8+hjDF+9krHrhCS9sFwoydlFEpX2DAUCTiO
	xgFGnS0+SjwI65Ks0CjbpoogpQCMb4YWYmcreBRVfA2Z66hEUCd+qm2oStkfqtoG4xiHc+c7WVA
	tGIM1Y3ZyR+ceWaa4bBAoL1NjiGoWL/0W9NO3jRXOeQGXP2p5g2VMhOuxd8OHVRiXr5FQu6Knw3
	9LlR27TzJKL6g4f9xpFJBldaSJvG/YQwPK47e1IOB1NP4WCJTr6CzVdNIm15yNLHsyHPpBJIq2J
	YeJg4v/0svF6SWCEYb9RFXFUfsMlDUDKI+xXhNLU5Lkxl6MXNwNMGg==
X-Received: by 2002:a05:701b:4650:10b0:1b7:750e:6036 with SMTP id a92af1059eb24-1bc089dc592mr941636c88.12.1797494657557;
        Thu, 17 Dec 2026 00:04:17 -0800 (PST)
Received: from jinchao-win.localdomain ([2604:a840:3:1e0::105f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm15907695c88.3.2026.12.17.00.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:04:17 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:56 -0700
From: Jinchao Wang <wangjinchao600@gmail.com>
To: Chao Huang <958028483@qq.com>
Cc: Petr Pavlu <petr.pavlu@suse.com>, "da.gomez" <da.gomez@kernel.org>,
	mcgrof <mcgrof@kernel.org>, samitolvanen <samitolvanen@google.com>,
	atomlin <atomlin@atomlin.com>,
	"bradley.morgan" <bradley.morgan@linux.dev>,
	linux-modules <linux-modules@vger.kernel.org>,
	linux-kernel <linux-kernel@vger.kernel.org>,
	huangchao <huangchao@kylinos.cn>
Subject: Re: [PATCH v3 2/2] module: report why forced module loading is
 rejected
Message-ID: <ayOXbDUZznuVDP7s@jinchao-win.localdomain>
References: <sashiko-outbox-260323@kernel.org>
 <20261210130854.848816-1-958028483@qq.com>
 <tencent_01B44153E8E79606175985160FF7608C2F0A@qq.com>
 <1f37dba1-c120-4ace-b092-731c4c4fb35f@suse.com>
 <tencent_82C4284872418219AC708B757B42C6CFDA09@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <tencent_82C4284872418219AC708B757B42C6CFDA09@qq.com>

On Thu, Dec 17, 2026 at 11:24:48AM +0800, Chao Huang wrote:
>On Wed, Dec 16, 2026 at 4:12 PM +0100, Petr Pavlu wrote:
>> A fix for this issue was posted some time ago by Jinchao [1] but Daniel
>> had concerns about how the error was reported and the series was never
>> picked up. I think adding this error still makes sense and we should
>> merge the earlier series, which also included additional improvements.
>>
>> [1] https://lore.kernel.org/linux-modules/20250829084927.156676-1-wangjinchao600@gmail.com/
>
>Thank you for reviewing patch 1 and for pointing me to Jinchao's series.
Glad to see this error report getting picked up again.

>
>I reviewed the earlier series. Its diagnostic patch reads mod->name before
>the module's struct layout has been validated. Patch 1 in my series passes
>load_info so the helper can use info->name safely.
Agreed.

>
>How would you prefer me to handle the patches? Should I adapt the earlier
>series and include its other changes, or continue with this focused series
>and its load_info prerequisite? I would also appreciate your and Daniel's
>guidance on whether this diagnostic should be logged in the kernel and, if
>so, at what level.
>
Feel free to pick up any parts of my series, or just proceed with yours.

-- 
Thanks,
Jinchao
