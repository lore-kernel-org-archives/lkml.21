Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928209;
	b=sQriRbimMFhtA/d8Qbf/vtjNC0jKDVWWx+FEaCTfiLRfHZT1E1Lf2ngrZrMkqJIzAsgL
	 k5/8lYlWHj5drkV4lRczJY3C9MzEAWSj1IFDuvSY70YPC6k0bd3s7E/Q2+4Xn1zBhs6ax
	 UOdbuK4rZ0nxDpkJ1nY8dl8ei4N08CfVsyJ4W45kDDPIJf2kXG2TLuXQ9rjl3lN/47EvR
	 A8SBRsloEDE2//30KrFJ33DL93HZuZLAN8EULNm1vUrwvmaDbtUKqTwdIhS7/iumHZx4g
	 wqf2k2SlbwfbjCNPwy/DVJLYMkSkXSReMh0ajxXaIZycFbUQ/UByxwJIlRqXsUx1j1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
	b=NPJoM/1OAaHqy1vNtdsmba08qvwDx/KsYtGXERtehfQr5X/Cue/7933eKd5fvPeuRAe5
	 pnhT7AMYHu7Og7wLZOs6g7xQokMlre0mMi8KbfSiw7KC166NSoi4argeWNX7P4gKuUr7p
	 FdV1PUN4LI3XDu2TQ+wU4r4Etz/wrbMSUjYt+SkOVGp2ns4WDlNh/wi+NtkQhUW0IPDUB
	 3ra+0AUJh9HEgF3pfRlOh4SEf3VAjBVWx41KmWTkB5ma+alXaL6sOze1Dwg8yUu+PlK18
	 q70P+MMYhtlDSL2qFq/TjZcaGgsp/2IALxyJKa0XEogSWXiS7i9QGDc5BJTS2E2YFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BF8606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BF8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so51637a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928206; x=1797533006; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=RnX6EFjF8Pux6d3RJ9GnnfcQ6DfT0Fqk3sTKONVGxeuMfH9sSofs/fAHEGMEuJ0fPV
         WB09Ub2Pky6PB+Im8I9fZlAqEWfSQQHBnZJBljP64cYuah2Ia4XkL1mPLWk9EwcLfJy7
         oHeNT8M713GSfdAAtiClSbfrRLtew+9H0DHAJvpya0vH6/3RdoYHiEGo/Di4Ot0JMHBV
         mhkEv9ki/VLjjbyxLZoad8bUA/QgiKFjoqMNjkYI0o1PiU8TMJYSCOF2Br58g5Xba5W+
         38Xk7QLtMlm8cKeFRhvBffCorfol3o/IJPFPt1mbSfJm2/2zDkKTGzQjPalyWn/6Ymi0
         Nixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928206; x=1797533006;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=o+7qm/QN3jZ/XoIEzxNzMZJvR9//ZmgIDO/g7VXZMOWxEy774A99tboXBR8TdB2F6N
         zrACDl2MJIVbTbYafFM4CgcuyePxtmz6B9K2C92W82Hh/HZvN3a9fy5ZxodLw8lOsy90
         8PRvzIhxZq3VG9PGON6qKcElP3JxSi7Cug7y2m070nYVaXho+3DJYgzWr2h/31rxxstF
         jFwhukb5caHA0tUYW4YqMXKaU7Z7qf4nE677dkB5NvhH9Lbco2HfS7BCPW4EFTYXttSN
         QsMPEZXJ0LhpWzRe7aNL6gFoAFbo0Id8cY6bEPiS1BaYFs6rkCwtbmlqkonqNrcfzSiR
         CKtg==
X-Forwarded-Encrypted: i=1; AL+hErGN23g/qMkgb62L84vEkKz0oakaIwVCqUJCqtzfhAHIoTanX4GG7qK35ki65/ZyjgPQYp6B7heNYgs033s=@vger.kernel.org
X-Gm-Message-State: AB4q+uErwTsENeBEKo5WGNTKoPXSdYE2LHCQrl6oTiElTO0qgmIFwoPQ
	NoUoH84mDPK2wcAS7mfyCDp/bosIEJ5D1WiySAwo50SNG3IslZd1rMeRRLny98tdVXE=
X-Gm-Gg: AZFdTZfY+SsSMMF5tF8FmOFCujJDgi1DWX1CSzqH3sout0XjQvy1YAGmmpEtrfqEMzP
	2llcpjr3+WalbeCFUlygKb2awP9+PvlU1LsCsjlHH52uvqAQLnDk/mxot2I80/9lE9MGrpDwx+W
	YgriFPgLMHvNjBzrKKZ6DQGfJMX7RuN3MGpH0jkyXMmxaLwYMHOgYlt6j1J9XjLNUYn+d19i3R6
	JqUmYgbENBr32vuPgm1QZiYyUwtOIka7qCFV+mhbvHx5PJ/XbTd0ImJjVDdYDAONrVTNOeSU6lJ
	qHoM109Fv09am5M8Lc8Lh0L05rlaIhM4D64JocJBlcm89exPzT6XM1I2moTO1Wni2rs6/t3RvCt
	mu4NgGLgzS1w6a9suqt4LFtXwKQgx3tF1ZFBmkfVvUeiq/bVak/mVlFRQn097Kv908Xtz+0WAbZ
	5622x7+SDA7XpIiiQtMXjRsQMALURpTR9RKG/56rV0NpbtIyoQaDNPdvUEuR3f5FDaIRN2xk+u8
	b9ccv4utESc4e+hSxzfV/aTKlzAIxU9sdkdrllilp33gcklnlkrKVlUMBN5ExvXUWGZexixJmO7
	rEmQH8XBW26LDzOrcKwB
X-Received: by 2002:aa7:d14a:0:b0:6bd:69a:6290 with SMTP id 4fb4d7f45d1cf-6c16c7bcc20mr142048a12.33.1796928206446;
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:506a:2432::39b:cd])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046ae47sm89607a12.16.2026.12.10.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon
 Horman <horms@kernel.org>,  Alexei Starovoitov <ast@kernel.org>,  Daniel
 Borkmann <daniel@iogearbox.net>,  Andrii Nakryiko <andrii@kernel.org>,
  Eduard Zingerman <eddyz87@gmail.com>,  Kumar Kartikeya Dwivedi
 <memxor@gmail.com>,  Martin KaFai Lau <martin.lau@linux.dev>,  Song Liu
 <song@kernel.org>,  Yonghong Song <yonghong.song@linux.dev>,  Jiri Olsa
 <jolsa@kernel.org>,  Emil Tsalapatis <emil@etsalapatis.com>,  Ihor
 Solodrai <ihor.solodrai@linux.dev>,  Shuah Khan <shuah@kernel.org>,
  Sechang Lim <rhkrqnwk98@gmail.com>,  Michal Luczaj <mhal@rbox.co>,
  Mattia Meleleo <mattia.meleleo@coralogix.com>,  Kuniyuki Iwashima
 <kuniyu@google.com>,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev> (Jiayuan Chen's
	message of "Wed, 9 Dec 2026 17:44:59 +0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Thu, 10 Dec 2026 19:43:24 +0100
Message-ID: <87ld5xugc3.fsf@cloudflare.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09, 2026 at 05:44 PM +08, Jiayuan Chen wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.
>
> Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> as it does today on a kernel built without the option. The rest of
> sockmap is not affected.
>
> The code is left in place and will be removed in bpf-next.
>
> There is no Fixes tag on purpose. This does not need to be backported,
> older kernels can keep the parser as it is.
>
> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The
> redirect tests of sockmap_listen and test_maps keep running with the
> verdict prog only.
>
> [1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/
>
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v1 -> v2: Fix CI failure.
> ---

That's definitely fine by me.

Acked-by: Jakub Sitnicki <jakub@cloudflare.com>
