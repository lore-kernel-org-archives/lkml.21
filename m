Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262300;
	b=hDgT2WNQIWMU07mHB5USFjKjkE9YVsE7ztHjxzGSJXZoQVf2wyE0YpxtXbfaqtG11sMr
	 yfoc3uPjAtXu+k3sO4018nEKaBlRzuPBD3URWDIqhubU9sRZawQIuNBtTwe/1SpDAZjvx
	 VzrnZs8gbV7W9EY07RVQFfJqKxEl9pXt6yGdrTsovYtMC4wSISoucJDhPadZR2gjEt3gT
	 haNTGDEWpH5XeuzZCKv2dKAeLUCi86AEYdGfCFGXcFlVOp0ng0QUzWwlNcGCxapW2kUc9
	 e6Zei/CMofqF0C11fZi4R8sFRzvuiEi+GB0whR4FepO78bZlZjJ1y8scaw4nsi4NmDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
	b=xOmkDjOW3qNEPa2XDy/jGJGJA82Q9NnC5sGn4VZUDQaATIIBXJP7smsyI70UwzSucJRe
	 l642f41Ua1epcXlr/Ib54M1qk7chxEn5P5bWA5zAQLwtCGJZLzzeZvwP/y3B4ev+GOsNo
	 JSLi7/DDEpKIeT2LjuHWSoUhsFQL+M4/Sove03Mr0erc5gJtjriGV88B+tmWOYEeCZw4L
	 FrSd0eHFPEvCAa5lIajaE/3HJpSMO/EGHhhOJgP0uMuzBO64lv7L+5wuwS/5OF2GT9ADd
	 hYktEWJTZ6y3OstWRHPUAGJAR6SlUVXweT2AiUResgPCxPNZHTf9Ol0VslxRH4cBkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C74606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C74606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZc9YQS
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a9f9473029so10240554b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262299; x=1796867099; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=PlZc9YQSwNPZIQDstGYRW4Sejb44GfF78cCkbIdbDq0F/H66ZUiEGvFU+8RxaQE9vD
         3NkO/D+kQCxjHjvBhsiA1CVg1pb46CK/ciYhNSTHadPZvTrPYb5k8OaO3nclb7D7udkM
         uNjXStIDGquKvIAFzWExC9WGXJadQhR4CQ2SDO/nScwGj7RJ2SQjmhH3xvJkyvv8HIQn
         G/0eK2JPwO6rYhBF591fFL/Q5nS6+mzpTdk/+okDiqd90CEIL+oYtA/lmHzYg2dH7dNs
         nJg+yatwThHfjdXf0cCXjDe828FwWtj44Zk7Ot6sLZQEoJ4HsVYSEBcMGscQPLbVj+md
         1PkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262299; x=1796867099;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6HElhFRzIDtj+90iRcSgyDIMkEgdd52gVGd2rSFluI=;
        b=oZMEIsPhFbJbLbOWqX1R8FKQjLMD7C42XhcOFqmeMJKrG+65wtp7Rd7OAHB7YZjxzg
         14cDWQhpNdQ7CIN2lD1WbOfWqKu+1TlORRyzaaxCBktBgmcWPXAkmoWAAGWBTyTnDmtg
         3PrF7QlHAN8CWVm/7JzR/RkWx+UtuekG+rrBjbBZJ8gbnL/8c8ss6k9HiJ7NQnl6bT84
         VgoTD/s5EsbyIwTyuQjUptmWLKbVs4Y/9CXfPOq4c6+xdFBSMycPYuTQDnBF1PTkNlet
         SdWl2218Ar/rdK8bPdcKKaVrTYBZ1ZZ2yz2davz215/2Qrcn7fcUBe7uLJNeKN7XT8gs
         X2oA==
X-Forwarded-Encrypted: i=1; AL+hErHveogsPXiNwqO3OMjCoWAivCJG3ZKZYIkUxELBMKNgbCTm8b8PIoUrKsGrZ28JRVvASa/+4tsi0HNknxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GEmnhl3mI841gPJ0T7t23XkoJ+8hVfdAmfSmjrF3V6bpMVDEi
	LpiHId9PtJysrDCWhNsliLy12JYXeNXFZoroxsEQkxRsKUtGmD/X5lSd
X-Gm-Gg: AZFdTZfQWPV09yewx1Yutc8P6XRkTV9xHZBZ6ldJ8fGrlAIAi47mChue5Qo3uUOD0GA
	7XjX5oCwG9a3dxzqECO8tyZ8RRFLSVZfK6/jrAtR86XWmOiXhtqmzsMgbFln58tTQdW0q7w6SKp
	NuXgJhEhXH78YiowqXNCjeFDJiRTH5O8QlBZg0HJSuYhP5xHbdWge6K9eoxRHmIDz6JQ+5W/VBO
	PyLp1Rr9xE5jCb1C7b++6n1H0W39F5T2AZ/HFEIYMpJFs0HlpSErGdRn5QBh0AfXk3lt0e/2+Rf
	F+udggG4YYLEymlzgxbY+5eu/33XTq4tHkpvmg7eunt2V6gAS5+/Ar+e+N1HiMAW0E5NQGJxcYd
	AZdaIGtCpmTEtzXaGFwuv61dN8K/ONGoL8agvYSrq8dcHnfCpy73yDuef6ccEBievE6zEJUSfWi
	qxIjDzP9eS81iukcShDgI/TiBxfQMEEaus5nSSSp8tqD+Dd1dZ39KiA3uaccO1LYqMFHz4hv2/V
	V6TByEfP1Vn7b2tdeH6YmoH+7iyiWM/lLicEhk9BVJCwi6vfYnyLiivFhoC0/2QMOppI7w4TY0p
	RmAGTY74HfqF3C3v1sjTttv1iiK/gdNUMhk61DoNeZpTm4oZenyObPBOFxFkWH+iuza1/RA9lXL
	y4VjkqUGEepaFBkdTR5TFFO28dt2mE2tqytrDZrG2Qyh2HwW9xYkX1GY=
X-Received: by 2002:a05:6a00:1485:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8c87d32ae7cmr43699446b3a.51.1796262298466;
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm23127980b3a.37.2026.12.02.17.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:44:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:44:57 +0000
Message-Id: <DNAPUBI5JFNS.I5B7K2RNSXA7@gmail.com>
Cc: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "JP Kobryn"
 <jp.kobryn@linux.dev>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com>
 <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
 <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
In-Reply-To: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>

On Wed Dec 2, 2026 at 5:29 PM UTC, Andrii Nakryiko wrote:
>
> Took a bit longer with holidays and travel to finalize and polish, but
> I've switched this to the bitset-based approach, see
> https://github.com/anakryiko/wprof/pull/170/ if you are curious.
>
> The was one bit of interesting "regression" in terms of verification
> complexity (from [1]):
>
>   slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
>   if (slot < 0)
>     return NULL;
>
>   hdr =3D bpf_map_lookup_elem(map, &slot);
>
> If I change "zero" above to actual "0", it causes 3x more verification
> instructions (which for the task switch handler gets me over 1mln),
> because verifier starts tracking zero const value as special branch
> everywhere, with eliding NULL check after map lookup, etc. zero global
> var mitigates that.
>
> If you get a chance, ask your AI to check if there are still holes in
> that logic, thanks!

Ohh. Interesting. Thanks for headsup. I was sure that all 'zero'
workarounds were addressed.
Will check.

