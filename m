Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963874;
	b=enlmxsYn8RL2ZH2MpzYTaxStoMe4j4MMCqCNm1YUby5oknybOKsZ5TjE8VqZml3cE++H
	 aTny/Uv8KeoGODXW7406i6aWS90MOapO65nB/h40WM80QTi1enVi5eWMc5AFRLhmnPswv
	 SfOWw+ANQxVVkeT5ywaQofRJfxU7cWnCkFgOlpPfa31UyoMU0RipozDggG4Ztn5trO7x/
	 66OlzPUIuc3GEqA+/ELqUHNWejyuPA1+CSCBWWvzhrRhXq135x7Z6cBxU9zq81hnExA/N
	 eivNxc3muOS8zc5OBDY/zd4c8sa4sTaDx2t17vnKd7l8c+ybjrt51mhJc7zWe16QKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
	b=nDspzJXUlC9vyOUdvF7vLJoUnF9O47425FBWuHZxjWWJ3Ie4t0/bcp9PEuKU/hkKbE7t
	 i6nme7lmRSVWCFf4H48fBBU6mouGQPji0mMSrGgX+FldtO/K8QcQjrWENIvG+XljkTI9a
	 oFGUGbFC9f1HrLn69AA38YLJQsfb80CMKxxhO0fgXf+ODzDpgjv5kyfSICWqS0lp90L2U
	 OD/Ed9lZM9ZXmBmcsn1jhIYGor7RXlBu9cw4Nsnd+OCGyQyNEu0T9aQ0juHZAb13g70eO
	 pyzomCXtsTB/WTraUqF/G3OIQpFeAQE1yYfTJK2O9Xjnuv/pqtfruuSc8Hw4OHrZ/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AqOx7+QZ;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382BC606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AqOx7+QZ
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso711088b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963872; x=1798568672; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
        b=AqOx7+QZxzx2w3TntuJWBWF7pCCwXdnvIsKs5OIbwH0JMov9QmfkUatx22/m56PRsy
         vDqljlSNfcBn9g4RlAwBaM8XLWhPnRFxJW/6hTOGJ1nkjsY8H0aMINlqpc0cPVk+pY47
         0kLdScvP+Zy8FYJnjt6+hngmqiLK7yv5DwkqwSHfk3obX+Xlgdr2OKqMZbX3cT6Q7Fyq
         aUlrlfjzHgbjHSQPm9htkoVg9SFHZmwDNVYt80+x/HoEsap0zysEody4QowqiR4lBjAQ
         +UmP13AdhhFoWVB0cINg4XQGBYXvvDJ0LzyUne9Ji7V4iRG7dEmaj8ZWeWm33f89nk+z
         qFng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963872; x=1798568672;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ0AnbkyKvX/lYzcpCdIkv/JbfW2NHn4zL0yvv77sy8=;
        b=FADnVZhG6g9mpAcZ4RHEZzBHdrw3596HiRimIwUnvC5l4M+yvqWlmZzL4Nsbqkvfu7
         bK9enovLa27EMQLQzk/KVXZHe7FWjkmG4Kv/eORY30ApbEJqfKHZNFNp7IZ1JZaip7qu
         9vk3gnOyLeC5qlxNA6hwju/KVC9mdAXg4R92I0eSVOCg0OYn9lP7NwdUlwRUsHjuLrSh
         MeGSN+5wKzcoB8FTeNUx3k1BN5xkDUCaB1t8Iy9pvIPGyw4V4LencOkliuB7xDlntyNO
         40G9E1XcpXJpeB1M4elFJSTJKVCgDLZe2hyu2X1Fq9ilDZHril/urDa2vn7TmSOKDoGQ
         2KXg==
X-Forwarded-Encrypted: i=1; AL+hErHuSmOvGzPik6R9c1bxaeXAETvaLTmnIn9cI+olhRHlj3nylywxkgCvCa+FHMCoQeF3RH8pRH6hGw1JWlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/++ek9Bns25YJaMod4sBh2hCnPl/JVDYEXe0BKq0nT/d6SdmR
	ZV/n+ImZLru+BCLE0QBhHM8dfCULcGzmWxge4J+u8y3rop0HIP7uWgRPEc87+OsR5CdO9C0XJ6J
	/gLqlANDAQ9BexzFLotetKMV70PhtAwfrPw==
X-Received: from ilb13-n1.prod.google.com ([2002:a05:6e02:530d:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:308f:b0:4f9:6348:cd3b with SMTP id 5614622812f47-5899e4ba0a6mr2677637b6e.41.1797963872047;
 Tue, 22 Dec 2026 10:24:32 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:30 +0000
In-Reply-To: <20261222023748.299461-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214082235.52793-1-zhugl3@xiaopeng.com> <20261222023748.299461-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182430.235525-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3] efi/cper: bound the CXL protocol error dump by the
 section length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, guozh23@xiaopeng.com
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Tue, 22 Dec 2026 10:37:48 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
> protocol error section, taking both sizes from the section itself:

Thanks for updating v3 to cover the err_len bound, direct dvsec_len
check, and memcpy() into cxl_ras. Everything looks solid now.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
