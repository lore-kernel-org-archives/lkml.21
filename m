Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605047;
	b=yeyyxi+iaHjfm5yO+zGb+KM6eVXseW2szZS5S4fTKqLK+sC+Gqm7ORmbm42Ev5BGNZxv
	 CLMb+2FdYPDr4M0dRhyKpiVX9rGn8b2ouXG20toHjUq7Kxle5cNkz3XaF8u4ZYBxfoJTn
	 CCmOjQKzJaG1lmo8fQA6tG6iwL2xP/+K+XBXVViGhGvRH46OfINsA3j8OkfqVpSWfccu6
	 LvWD4L64EJKpJkS3ipCLIgL6fVCVfOdF1guPBEUg0URXZWPXie0UIQoXpG9a3MUcRBZNK
	 ajwwec6/R7m23RcMYXTEGrHNElVdk4C9ILn0lEyRRHYB2LH0SsS6A5wB80q/VVx75ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
	b=NykC34S8/tuV3Osal+nbCPttpj0ODtHBpsrZWAySksFOn+2Fn9lbMh5r3Ck8r+jUtchR
	 0GPIkKISLA6UgWTU8bDkTQJvSaO3HT+Pi28Lnsw3fThMisrl1TXAW1EX5hft3pbNc/zRR
	 UPekv9izIVTLedBfC3bzrRp4xYqIUfuu5x/ScSesiRy2IZvoq3ocWrFMpl5OefViEK2lq
	 5b3IsJAoMXKISOAkpKBckntWoQYZt1mn97S4RFgBNjZTyKsFNoT+M7F1nxbYDXVjYbnQM
	 9sfM5nTG9B8j0f+Hg8ZjFHYBb1l6j02OFwHVCqNquW+Mwdvn0AJlyVBfpwd95LRlefw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Gey22b;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD6A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD6A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Gey22b
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so19879041fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605045; x=1798209845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
        b=r8Gey22bTmk2CImGHPEDmUOQAJt+DdbDhCTPqK8Q4KNPO7IUmD8NADJ9THOQexfc9O
         4dxxPc8rgVf4wq+X3Sp/XCY24UV8Vsb6RiUR6+UZmIQCeBAMx8gKJFgbL+JuChBcu+Ji
         y9o1R2MPu+0OHdV97DemhxPLx/AhH/KDuM2aqoQBxKnUDhpc4ZoWJbhNRcA/CLt1K38d
         k36uUHWFizFvAm3sJDCEmYGcWyCD7LHgV0c2EvlQhZzwOziAJznL2RsbZfJ6f8N4cSH6
         unY0l4Qut5/rlDqsGz2wiydeQBAxHO48DSj14b6Uc7Ub9LvknAPIwrM2CXl1RgcY11dP
         q1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605045; x=1798209845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYkA1uVJ/RzjbuZTHeW9gPBncJqyhm6wvFM6cfS4Hi4=;
        b=xK3mxgKnj/YPhd9gWMlxfzoVnSm854Ss23c7Ac0vY3X8j7IQIDeqUcvQdvp51rON++
         +xr3VZMrWqwf7x+iNO+6+WX2jmewLpva1wNuaDDZX3GJ0J34EyYpIL1L5HYuGZX8avGR
         DdTHuVuZ8mJ0+6Osd0phq0LmXNZI/4Nj3/jBNVDzKC2Ew13Lfd+fYtiwxtyCZJq8ScJ2
         9SH2QO017fyPtAPdqRzZEwVGsgc+bmvUkJZbV9i3rGLf6kagTy8Vp0eoUYPbiVhZoIGf
         ngwyeMBF5FMhcYlwfHVxwcsNpgk1ytMX7PB6ASqpBaO5V/YtcWpfABexB1BJvIk2KRyA
         5anw==
X-Forwarded-Encrypted: i=1; AL+hErFeJhZfi5O6n8hTWBdBy7sDtyPfUqZ2uRGiauTsH1i4BOa4FvRiyNcUUFU0Hh7fKU84cZPRfZTQ7DrnCFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRgkuMsg2mdn1huPVkbeHmW9AVudceB4bTNLbaYpNui5t1trQN
	PAnCZoH1LdnB+uPK9uDmUMAklc58x0yegQZzV8hEM2MZdw2+Jmmm5oHA
X-Gm-Gg: AZFdTZd/v9BRLEhA//ODx4NnnAshIn1AvnubDIut6M/DE6L9f0GFmj1DsXRBLL8g+tK
	i3fYuNfeuktuLoqMa6+TF2GVfRC/T6jjtKehXnDrE92rRx3AFh8LhM+z1z0ql8OBFaqpZuiIOFg
	2csaUpQxmP05BwoaBXj7r1E13MNJEarCm7LtNYoLUyHFxLdOrAgto3egbLxMFpgaj9xlRKsqQsm
	6w+VLwDMo6v0+9rcVg/3IhGcJsYRODimODaNGqIg9wgWFe0c+VYtVdG/HYfyR2G3xdK5iwlcn+8
	zBIlvQteihihK4x3Z8bvtYio13AEw+qdlj7pZUXLyxkpCQGbwtG06PnIiBz6Dzjj9q790AaypZ0
	uAsKkm7K22BGTI+25qhh+ShGdoNFChRs5Ip9ge7BnYIAmghg2CYXrs3qY1Cw+J+VHCm/P0ZXuB5
	rnDaQY7QhvEImhxEJ4cxEZ7m4RT04fxYCFkmPD0Cx01GVwajv1NNfhhKcKUwyAsdDJZwwigMMzO
	5ejoFphEIZeKWVyyB5pZDPj5AHggg0zEaNDwGtK+Fcz09JFisRWMfz5S33anNPymS0hb8n1jOAL
	XgIVmsfACv6IATfrjP2n3TRZ8i+jpFZbSCgom+zDlg==
X-Received: by 2002:a05:651c:1443:b0:3b0:2810:8c63 with SMTP id 38308e7fff4ca-3bcde8d883dmr6234931fa.13.1797605044647;
        Fri, 18 Dec 2026 06:44:04 -0800 (PST)
Received: from thinkpad ([92.36.46.55])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20612081fa.20.2026.12.18.06.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:44:04 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: NicoleBarnes6102@outlook.com
Cc: brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kunit: string-stream: use "%s" format in string_stream_append()
Date: Fri, 18 Dec 2026 17:43:45 +0300
Message-ID: <20261218144345.33159-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DM5PR20MB213432FE4DEDF83C0E02F805D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB213432FE4DEDF83C0E02F805D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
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

Hi,

> --- a/lib/kunit/string-stream.c
> +++ b/lib/kunit/string-stream.c
> @@ -148,7 +148,7 @@ int string_stream_append(struct string_stream *stream,
>  	if (!other_content)
>  		return -ENOMEM;
>  
> -	ret = string_stream_add(stream, other_content);
> +	ret = string_stream_add(stream, "%s", other_content);
>  	kfree(other_content);
>  
>  	return ret;

I tried this on top of next-20261204 with KUnit (kunit.py with the
lib/kunit kunitconfig and its default arch, running the
string-stream-test suite).

With the patch applied, all 13 tests in the suite pass, including the new
string_stream_append_format_specifier_test.

With only the string-stream.c hunk reverted (the new test kept), the same
run hits "Kernel panic - not syncing: Segfault with no mm", and the call
trace includes string_stream_append_format_specifier_test(), so the test
does catch the problem.

What I did not check: other architectures or QEMU, and other callers of
string_stream_add().

One small question, in case I'm missing something: the From: line has
"lite luna" while the Signed-off-by line has "luna lite". Is that order
intended?

Thanks,
Andrey
