Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632673;
	b=wqMMyMNTzx7jPbw1kW+kkigOmMuf92VAKDbnMNb9iw+3z5NdfZra/yON4GEzf1k8AoCt
	 NgsPVgNvYc9Rbb+IHtWORX5gEg8jvZobHbH6E53me7YSKuVpe6Z6B2//seQIXIw/bv3ka
	 iwDJch0FlaI1ax/zdjqWu7/NzObfZpOgdcLgCbimvH+eOvheC9h9yxpuzMbfyk2fUWl4v
	 yzDA41iLhCgSVGhl/7I6HItrnqnMYRcFRV+YpYtUbYPiZtWXdyyMLUaWCXXLEn9fkrEaC
	 pKfvHB+FSBWNHJt+h3ZZsRBpBxxAlpEkUqb2PQ/rTEv8Jr06uYopHbzcDNZ9QZLEfxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
	b=nD4wlGxv3rpAcCXUGTc90bQy7x4OWNGbQld0VScd7BuHksB8efTSPsqfDbf0iihC3Wre
	 j19HK/zCErVbOa3mQeoMjqTlZLYowq3yLRzhZoZDpm+nThg44e5z03AZJWRdSDzJeyNOX
	 +sAWXqKv5KVyf+QgYe48o0jzYSzWhgU/pmgKy7+cEW2tHJHVGON22V3Zx5QnJFYqvCfUS
	 SmB0+ShXJMEn3Qp0Ri56/7YoVfM7D5e94LfVmPHV9Ttuz3/Vx4FvIjfJPafDcD1IonJzU
	 a7I27PPruJcjFzPK6VT3IgUD+YVrDy4+PF0JX4kYXk6Pbu87FEA15xjr4w/trCG+3SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E0C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E0C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71e0182e84fso297180eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632671; cv=none;
        d=google.com; s=arc-20260327;
        b=n9DAkUEm1ZZDFzvJ177hwrDkpcU8KKhQkGVolgak3H42l7Cnyh9KVKp6H4OnFqBC9B
         aPnFi1ZMBsRCZDYMJk0JiEs5mWAaSSM/uJHelcWWWGr/uaGDP+zAZ6KyehAk9cb1+Dz5
         jqJaAPso3OKFA/tYVnZq8acCo+zQCMZNHFLMG70VSvceWzS2bpwDAhIIQYUeHK3ZtWgI
         6k2qVczPkuL83NjYUUN2nq0M4gTrPKBrKMUl8cmW9Q8DotJBVf+2z/7kTCgVOzKOVSqQ
         ZCYB1g+g7xoxsVvZM8yAfrANHvwAdbWapT0XDID1BWbZ39wjs7sUY7I21uwDfMbpBZMN
         MSxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        fh=Yml+Kk42ltbsLU6TmhQ/k68TXBctgJjyRxpCWh2u3AI=;
        b=PBNYs+2HJAwgXy54e4ctviq/bOWBAt0WPa39QQodlmStcO7+OGp4+GMtjSt7WE6i+l
         CHl8asvFtb/gBRXDXGCn6l6prI8v4+q5l7TfPmBgDA3PCSPyLjMRXLIMscpwV7kCTeIa
         8TJ0p2KTknfvPHaEaZBdkRpCOlSqpNWwS9HPEb99CKfhH13sQp0dZTqXrlKC3JrcV+6l
         zXR1jJHcxNK7ljKgyVPCPtEQYJ4TOJIBzvO4Fs1wtea0Yd9BXSBin4Bxj3mzY2et8iz9
         BhCmsCzmgc2DiUIpw8+J89PlCSTm6V3bxTTJfzsbBBI3A+TmQ57vgfL1YCezOI7he6g5
         Am3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632671; x=1798237471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=ggAkeaa1l6Ae64UzBaMGcm3ap2BzdSz9IO0Fb4g2cAMg8pTcJ1U3fUENO+QKYP/wuR
         S7B6Jh1vugPTmyD7anUDCoQXc/VyrPsgL6APuX7MWDng1JRh00xEzz9uOlu0XAwyKC5a
         /w+9idzQpomPYNOpDGO0yIY3Wg72NrMCYUAWMFlVG50hxolYIn1gA9u916OJz0fYT9TG
         MJUAvGJ+8trtK2Io549WPnh0wbQTDUqXAB5n2ZJMFn2FyCsofYv9tCI1k9d6F7VMPyOn
         OU9MtqEqRec2m18RjHF/t9n8Z5ljKJF0Vo/0GDuQkc07oMzkILUsy9PElaFV2zNl4jMv
         VkXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632671; x=1798237471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=klg3yDe8I+NHopQOJtwVKkca8WL0s+i3BkrBEUCJPThEWqrhr7U0xG7mrr3ZHAYyvi
         2jzkKEnfkSr66ILb0uQ/5kyAe0Ow38LFaeT0/+GEdi6+B+B7/xT/4SxCvbuZOhUgIiJj
         BR+jhTEN0GU2+LKJAz/34MzLb6I3iPR9Sr8bx2bWcD9RhbFNCr7LbSIN0AGvFQ91e9uk
         lOO/pnOjtgxwfmW+NmAvCmJ+vnKQXyQRNjnNOJsCXnric9HdlKr+92tbLFOjej/eQX8k
         +PC/JW7zo0hhnzN0bsjIwQ4hsp27BsePjhKmEr69D6ok9R+TL9R2i11yIVN1saLyrU6q
         nvuA==
X-Forwarded-Encrypted: i=1; AL+hErFQMeJPqcT1nPd2ETz9W2vwh81gl4AWGHLGVoD7+/xM+1wkhvdkUOVQ/gqokp1wjFaF11usLs7zUpgToq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpFODSINUW2eiD24/2zsP/UhMGXb4o1c8FRT5ECF9FiWPysZMy
	TegWNggR0nj+KRqGqvZWj0lPtilWCf+vaViZqM1Kt6nFRmj/i7ElL8qIEuWYV3rMISQ/rrojXlw
	+Frruc/0n3f0i9aMh7wgrVknyAELB/i8=
X-Gm-Gg: AZFdTZeZeooccd16rC3vqobLoVl9UOdYyFQ6pni2XAXpKP0LypMP7Q4Czg6OhfzrieU
	4408OlckIzcnNavh4t6YXIBjIa70wCWO7u9Qf8GgDIzvIfhOGn22CEXpSZ8E/9KL4H1I7ufYAn2
	3nqjDTy+jPQsfarVU9WyM5GDT/yz/5GYOhMBeFxYHMJXQaAe+ODgarVNuytPiwwKPqlH8SZdFt9
	LKaVU+sGDW5UAP9cHwAzQZaUz7fC0GZ/+95WBgXUvGgwqrIJK7q20gvjHGHqZWHi00rS6l3qw17
	Kpl0qqt8mR8XQCmHVS4iAe4oDHkUHSNbxbYJy0a8N8tjWbS94sRd1S6L8kiaGnonl4rKG2SYa2v
	WNIselmNw2gq3GvQoqAwrgBhdSAptTcV4dGQyJ0AwvJkZo/59b4nNYPqzxtTheFDCKBhiit9Bdg
	==
X-Received: by 2002:a05:6808:1a0d:b0:580:be1f:2812 with SMTP id
 5614622812f47-5853b40bd2amr234929b6e.0.1797632670847; Fri, 18 Dec 2026
 14:24:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:24:18 -0300
X-Gm-Features: Aa3M54qVUkiIefgfVfoi90Dd1kXct0ulVmDJyYB4UqXsbVjyy74o9ZQQDo4PdMA
Message-ID: <CAGSyskWXpoKzAR_cSixf2yeGY+mrEgB_JV-qb+c9JqKJ7wvSag@mail.gmail.com>
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Say that each target has a console of its own, called netcons_<index>,
> and list console_name in the target parameter table as the way to find
> the console of a target.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
