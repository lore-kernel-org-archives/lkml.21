Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907503;
	b=QEmxRcjT646Io65cioB3vOcb0MCH4M7mRRV1/r1jrLuNYj/Dh6iHGe2VGkkhSCIsXRP2
	 XMV8ZasceJpSXRdYQxC3bKm475Wef38vdsPSX82WbcZ5uiax//HI/m6+ZHtmQro1WOxXG
	 sF58Ehjj5T+J+JMyBMvFnqukUantHq2QVo5/m7KbV7V1qO8wlY1voImCfDZRdWliBPnsi
	 gLIpwGZTIanWigdM28Evfbx2Qohow/L+yadPprxHYDcuFKFk8ylQeS2pD4Yxjgg2bUYI8
	 4S0Z6RD3A6hMCd5mPlmRLq+VkjfaHu5i2K15JgfltGmTFfko/pPWnYNVDmQpESYw+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
	b=Px36wfmoWaeC81Ol+YU0wobrAArJjunL/wpNuwDbwbbHVKmiMZCk0Qw2ttwHPM0jYmNh
	 avek4xnfAn2aFMMEq3yh11IFj7sBIgxMb0X78Nemb7Q6bsuIRVZ+LEH4zL+Fgm26EOlQz
	 fPPiGxgvmng6rIGDx/A2LB/WEvpKQt0vZ7QAE1tkCtwtKBG6EnFwidOR/s7UZX0vPwrXh
	 8KeRg8BS9Gs0p/FLP4tNILlcjGFn+DNarkxxu2JRQc0EC/0U7zPwc6jdoxoqIKNLyIm2t
	 aedaG3YDk9BWN1WFsBRp0VQn4PR6yzTrVsBLSVnSaUUxVMAb4O1YM/xrDgh3rRV023g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FBA606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5744085e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907502; x=1797512302; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=PXhc6T4yHp7O1/ElmaOdodOgXlDFuYq4lyz+u10j3mRzfGabAKmWcVwwOX68/jMyDX
         1MtOy+7Wp2K4mue3sA1pXdQgodx4RuXBfBaLkBxK+AeMktUeE1fSOcmNGxCz2IXBUeOY
         CqT9jXTEWTuH7gNRt2hFQ5egMtt4oE4IRPtO0g/KpTRcBoJQS9p4btjLowycxv7GSonb
         98mhmBAuw7PnCs3hEGgskzPIx6YtPGdlpTAkA0RmgyMHcm/wDX5XPhyhOcJSJeyl9HM2
         vi+bFY26o3MzU+dYA5EtNLwzPNTl9EMg6xogtgkV1FMbYdDaB6I5otO4Ot8o0yWGEAtb
         FxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907502; x=1797512302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=LTKiTog35p5/b74CQGTgnoJfgHwSyH0Qn9iYyOcinRRyhKu4raODQHV8wgtNIZ+u5n
         /VLGA4YHmROzrlRw8aha2RCNbJeEy7+S6+0QV5G2Ppf4U48S73JYbwhauQbO7IzTLKCg
         falB+2ZSNd5z8yNjq3fPGYg0B5dlBzif+/hM22XUPCt2+EhSxIr1xzvWXmSAvSjxKp2x
         h5Xq50GzkLXdrw4INntjJbKBNYjMJmnTKq3kqlZ+RNpFNUqdZkm97fS8V9F3QwA1IMIv
         fatUVJhpxNbSKfSWCyVw/tU8/N1dx21/lubpBicA8iqQL0WLYcd0wnowvyCbC/1asts5
         Mtow==
X-Forwarded-Encrypted: i=1; AL+hErGsgSzp1RAo3Jep1BthP5nfpLmIxcFuq2eSsrw/CaNygkPeqVL5La00vJMfUN5VlTpVfcqFf3T8AXYBEqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9agHbBhGIHHC8m6yp5VjSjEZ+8dPliVeFuDyPNUfVGS729nEXO
	1RHQueOPTrbOUaS1eIS8EPOsyehtvs3qxGwz/1DnHpKD7bDlyJrFtXn2
X-Gm-Gg: AZFdTZfnX7fXKQ8xi+a8i1z+2S5W4XGXhKz2XcsL/ukKd1yhhl4gLITeWLb4N/xcImz
	Q/VAH37SbbHQk2EO1LW9wZnh+67D8qpKzADosjugJzp9dblGqxyZ93s2d0yvxxOQIgT+MhxTnQJ
	VcsOFG2tUwm3k3xBLG8EjimQ4TO6dY2eB63eVM+B/GadSyxVa7kSfTbhpV6Pq4KFz1LrFjLkylv
	sp/yVDipevWwE7WtW7DLImVTXME9p7voueg1OdWD4r4ZJPrEExSKVMn7tfGvKRhes1bZizvsJYt
	Gqvj5j6FRJsGuZoFxDbHosZ4cYV08mwUX3t0zhYAMy6zt9RHYYr2SifhCLxqVdH6CjkRE81JbV1
	Rol4BPHXx2J/kgLEqH6vC13Ip4jppbNrixj8PFHg+rzt+fanlwIFeHaL63ZmssVW+/SCO3KHZyE
	U9w7KLPdklbjLcxclSLAF0JaDs+VAxg4jPqWt3BYrc9Ttk4WM7Z+3+QL43udvh0WU0zb252TpYw
	DkknoGvT+3GQ9QGzCV2kVAzJPWzOR0+1Eu35UDhLFVaPBZYpSaqCDXIS76tg6ATVWRLMSd5ABHt
	REv8zkB5qO9rLNSmJl4bL+U=
X-Received: by 2002:a05:600c:8115:b0:4bc:2553:87ab with SMTP id 5b1f17b1804b1-4bc25538924mr2161805e9.17.1796907501492;
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm49842725e9.4.2026.12.10.04.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 13:58:18 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
Message-ID: <axqh6hdC4QJEtOyh@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-6-jolsa@kernel.org>
 <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
 <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>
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
In-Reply-To: <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>

On Wed, Dec 09, 2026 at 08:12:53AM +0000, Alan Maguire wrote:
> On 12/3/26 1:50 AM, Alexei Starovoitov wrote:
> > On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> >> +	env->log.level = BPF_LOG_KERNEL;
> >> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> >> +			      data_size, vmlinux_btf);
> > 
> > btf_parse_split() does kvmemdup().
> > That's a 2nd copy of vmlinux.inline and it's never freed.
> > It was 9.2 Mbytes in Alan's numbers.
> > The original stays in memory for both =y and =m.
> > can we parse it in place like btf_parse_base() does ?
> 
> I think we could in the case that CONFIG_BTF_VMLINUX_INLINE=y,
> but since the .BTF.inline section is not SHF_ALLOC we need
> the copy for vmlinux.inline delivered as a module. Similar
> to module inline info, where we also need to make a copy
> due to relocation of BTF ids.

fyi I plan to try to do it all in user space first, as we discussed
in the other thread, and let's see how bad it is, I guess we can
revisit this later

thanks,
jirka
