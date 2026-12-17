Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533365;
	b=Di9naAk1KORubXZBteWzY5Yzz3BGg3bbNxVVw5KwZgef52JG/4gVaKFY1NtuySfptUT2
	 lH2PhGiRcMpmiHX7waAVxd1WSFT89geS7XxZpF8jugdiCAPDCjXHHpKrLDyOFOWj/XqIv
	 /4gF4L7olYvZJUMrAdF+4JdxuSHRQt+LDF83EJ8uy1LI5xKJSyh4J5Zm2mo6R8hQdvp0w
	 0qoyBSDdYhqFLJP6ib5mg+KSVLrYFL0yFx8U1GU0Bbpgn3c7dNdkopymBF5rslcJZpKup
	 KVd3G9mzWMXADuI0E5ZRgdpieqHojNmXd/Cc9M3PFBVFC09doobvPxSYKocBmzEbbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
	b=OnKCAh4N61HZxEBOVM0RsZBe6hzAurU9ylXRCReJV+ZZvmWUKPtXtXAUO2ivG4y5JpZ2
	 Gb154/Zy08K70/77nnMYEv4IJ1nWiowwd/JKCDDdIn3WQSBQCVrIK3nHY7m35SF4QD2mf
	 Lcy3Xi4omTQz6ecjA0fkly4Bz4aMtFNSG4d5nWYhjjw+kdFQwZTkFZADWXpt8CQGJC8qS
	 MFTdSeIosrCyf0F00Z1CEmGXm2L8UD1yIqBHS9FevWx+cicNK7NSNojmTAbSS4gyxFAPf
	 ueo5gOqJ6X41fWaMyWpYoE+nalPp+AOWs8YyfHzJXP5TYFzg5FnjjJfWzoqOycIWojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGHR7tvh;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD1F606C96F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD1F606C96F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGHR7tvh
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1013557a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533365; x=1798138165; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
        b=gGHR7tvha2jvgmji7ctEM9nN+zmL11hxbwRgxfr9WxFAEeQbi2wQ65SQF+N8Jw4XLn
         /yJvZzAL2gHqqbM35QRi0vTLyHpS85luShGNFF/1YBrCQyfUFJHqkPHwpe/O7x6KiRr/
         27JTjhLGsyDqW80TffueVMHQtPm2E9/hrZplZSrKVDco3HiwRfGRMsMnqD9LPHfzoPy3
         gy7UEPd+hNXPN3g6MAkUPByAvQWLR1dMKJAuHjm6y+X34T4+TgkPW7098iezw/wlfInm
         zdNG67NXrTaZP9UayMz3+fRuHeZJBH5WWiftGjyp1FdI1TwrBAZfEiItzSjMPR2PAwRg
         qIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533365; x=1798138165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
        b=kZuLCdPwvUwH8ztJ0Ax1Dysv1tXtm6VkwZvcKnPlTMBAVhCRP+W73M2rNoVpfM+2AL
         yFyLEO044p668Ti/yp1VY3kIy1tS7C0WDRVODx8iOaxnCTMkCEK84dTtX7q8Kdn//D0y
         bXpDVAoE+AVZqbj/V+tNJ2J5rpWG5kjz6ottE5VLRXN4OA1FJa2DCfaeMctggXZVbjoo
         YdJGg4rsiIuQOBrBEmlXME0hmFBYTL361Y01puCFtq2ERaBxxu0FoKTtJt12XElNcNBs
         pIee+b+Cjz0Rzg+ikEk13uJKtlFkACQWjJHwPbpSpkE8s2VnwXDoyeFY6vGffJZasWj9
         GTQQ==
X-Forwarded-Encrypted: i=1; AL+hErEgxYO8YCmLRSwsnfFOl2/MRhGoMo0UC9gP/Q6330O1bPFxamTRZ9mvXuVMIZcdH8Az66A/Nx2oodtkbTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzFLtlznZz8yGnSjDe2izXyMcIBQR7WkuzjVJuffwRmWBx+/5X
	HNHO1HtYtyF7hDmL1CSFCpsMwAxWRHi7Q8Qxv32XfPMihnP+Tqg5nZyhaaiNFQoNgVL2YV9Xs3z
	xnxkxpp29gFGRAe1ZAyHi+cKXnD0ONG/VJw==
X-Received: from pjvf4.prod.google.com ([2002:a17:90a:da84:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3c84:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3b97025706fmr1801671a91.31.1797533364726;
 Thu, 17 Dec 2026 10:49:24 -0800 (PST)
Date: Thu, 17 Dec 2026 18:49:24 +0000
In-Reply-To: <20261214082235.52793-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101644.1859654-1-zhugl3@xiaopeng.com> <20261214082235.52793-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217184924.1358144-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi/cper: bound the CXL protocol error dump by the
 section length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:35 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
> protocol error section, taking both sizes from the section itself:

Good to bound cxl_cper_print_prot_err() against length. A couple of
edge cases in the new checks:

- In PROT_ERR_VALID_ERROR_LOG, prot_err->err_len is still unchecked
  against sizeof(*cxl_ras) or length - size, so a padded section with a
  short or zero err_len still dumps all 88 bytes of cxl_ras past
  err_len.
- In PROT_ERR_VALID_DVSEC, checking sizeof(*prot_err) +
  prot_err->dvsec_len > length directly would avoid relying on the
  caller to keep length - sizeof(*prot_err) from underflowing.
- Verifying 4-byte alignment on dvsec_len (or copying cxl_ras) would
  also avoid unaligned u32 reads on cxl_ras->uncor_status etc.

Thanks,
Priyank
