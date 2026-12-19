Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797671811;
	b=zGftl8Kwlt3eyduO4hKb3fshemEDVrtzk0Ikx3W3YJ/RMSXk8ToeDON8H7RmwTSX38sC
	 BpcZzW4fZThb6ADsI4B339SmjxVklrp3EzQYpMKquU3J39KxPqETTW9QjdJpwcTuzUr7c
	 YsFpDyt/0FLLzfnwNtEzlWfVrcYNKDGCqP3rUpWTWywK7lF+qgeobw6TwD84fLf5V4aSf
	 vtbcElHxFN5F9aZcfsuFhUuxyBMDZGgfEyuBMtZrMJnDoK9GiTu+vr5+v1PvR29tAdJAy
	 1GVAcwco8bVbOBs65K8lZMjq6b5weeHdwLc4Jgt/HqTb02vLQsZYzAI3mej/jp+ReXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
	b=nN4SMRYW0xTkA3X4PIFya5wlvx2sC76cu7QTZ0mpkUOblV5j4mwnokRCmY00+On8uHnZ
	 7MoGMT944q2C0Src+y89pMqSOoSpfBOJUUUH75Dt4MXS4VqqoknaVOt49ipyBpawwGk4o
	 6/GL9QBpVymBPrJIhTWq7wH2xlwy7ctRHDikdGyY76UiVN93SoTNh/QpAnRPmi8Ik6NWb
	 H/Vz7glw6N0McPt5u8Sv+8+Xsz3+OpgTlbHVe8Dui/HCqC5GFk4mNPVa03UsjbaH94gUl
	 j7XKnYdhJyxhuwyrXmKvgt7OmLNCZyQYuIcW1uUnxGEurs/Y39gnRKXXjNyvhoPix6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6;
	arc=fail smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18FA606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18FA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso5917257b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671810; cv=none;
        d=google.com; s=arc-20260327;
        b=mu061gxszDr/48mbjehmPHo0PKNsT81WusvZv1MHFn/DwEARlcusPLtCPSXicykeaE
         KGhRZmSfHuOAJAUowluFNxe+PPreJfLAJT3FPkhshiN6p0HKlacGAotngT8jjwO2JE2Y
         RjP9qMj4MKN7300gwNHRKIXedY+71VOWZw0C+v3KMqWHFfFf2WRUWgOmtUGRhmDLl7WD
         4j4o3vsF0Y8j6c5HDm9G11O8fejaDbZVd86cek5fLvdgIfgWou88uJ2uMqDh1mFUHQug
         /wFLwknf92dVDT1DpjoEco1OhEZcjcvqHg9cSoqXb4c0zlWNJEOm8CRwbmifGNfG9uju
         c/eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        fh=VAoPqdJZMVEywoMN+QUBiAaBtAR5oliaDh0hgrDcLSQ=;
        b=mzwZcyv0687eke0+0zH/6T+CfswnqUsTHW/nagmISSsrUsf/90sCix4o/CoymbTrln
         1JmxfcQzWmn2B/BVRknnDyCgokiSe1Vi7B+NJbNInt8DnVsfb1uzM2cVyGVpAH8ibKBh
         +doy/zDuNZcWqF8tWXhGWLftgV7XsCutFmbLtE+f5cGii/PcLOfylr569y575H140D6E
         Y4/bI9X8narkagjj4cYxAmeFGQWHX/tFzJh2a/oKrGkqnbrzbm/vcRxkgDEc6Fu5Rg0C
         QIs0s1Ifx9pBYOWUCy5T7OXqcOqy1HtFdojt6WJdQgwPFVif549TKdw5eJZgyo40wRWm
         oIDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671810; x=1798276610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=nbB8qQB6epkEDkyRhjDtKr2SPL3naG5D50tjiHHoFNkx98gLMPZPwsm93+I18JfoI7
         Rkv0E0otYGlQE8M6M4IHZJJLAS6mBi87PSyUqbXdc0IU3BLxoPSxiKdQkdCg/8I+2Dg7
         E9JsMBbmdUBiPkqnCir4O5U5BlZXkOvroHTXP40oOJEzYcbxVdQ/iqR7HdUxowRPu2Mg
         WVvjkMse3Y04azvLxWQl4s/j2atVdtax1zGxa9kuOzRROQklyHxQJx1ZssJF4Nml7hC9
         EQG4QyC8wCnF22XiTYdyrfknV/wYArm5NYgTkC02ycwwHD/sa28eE80wjcQI+u3ZwxOI
         9tbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671810; x=1798276610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=I+yd7yoyZk+Rh8ZDiH5CKm8FWgrD7a6Tefj3PIz5jByRdjgZoyfJiyM8ExrcHvqSKG
         lvLoRADvOQAqSF2fp9qufWU4/5fQLjm22tspwv6HEagXFFnGcqfrSRM0NfsYoI+ujYg3
         cEDwpoI6t5CcNIE5MqI1WP63UQ2Uy3wI1QDP5Vuz3dtE7aSyuMlgAt2IQXyyEjN01xT8
         tWVIr+FHCxokcr1rVs+pqiLigQUzywSiPaZUd6gYp7Ye5+vVT1PRSUaVOmdeqgSZ79FD
         JQljxeVgYVfsVYCR4sN4vf4wLxmoKq5UorjHbhUXc7tlBvt9CxkiLWniVv5NpIyXHCus
         uugg==
X-Forwarded-Encrypted: i=1; AL+hErGWc0DNI+7miHuuMfysxOwon4YXMXanELLbWD32Rg5I8mE6zjkKGDGdbQzz1qebNnsNN8Fwo+VnxfpF+7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHqQfJh35KvbGlXUquItbOZHO01OUvqwG2DndBm9t2s+VkXV7O
	75QKi2yYZqNmD0URnEbnSQQFgJSUdK5+XvniWSjeJFpvriul+J3P1QcQpRolb8XZeMp+DxC6JmC
	21Er5lxUgk8tUUSGvSJW7bpzYOd3i9gI=
X-Gm-Gg: AZFdTZe+CVXjRF1Wqiuock0sr3FgVRbMX8IRTUW4cPoUKuPSS9sgCy1GVAMLVvQeO3A
	ToCdcsHO4MFecqnpSSwTNoaMzt8z6p3zxUvLgRS3vylMk1MutEgVqnK3Ptwz6qGLq6tFEx79Zws
	GOAiJdzgjSBVvjkuIx5v9DMf7e/EwsusmUreuQJViqsOWuyGBevtHMfrebcyYh/0yIPEbUs6/65
	thGW2G/AqXoAfmTrDTWNvLsScIMus2hQn4VIryWR8QMEdanWY8ZKhiIPMU0R/PKD4kDDKrNi6b3
	OJ6/jSiJtQwz0N+42k30/ORWZUPMyiY4WVKRF/7ZgEgfGYBhO1aE8Oc30ILg/oSoAs2g/iVjKUq
	VhEEBfHbb1Nw1GPDBvic5SEAE92UX7rXQLZ2YoGgaFfN407Cnhwv3coahTpM=
X-Received: by 2002:a05:690c:7107:b0:8b8:e833:e7 with SMTP id
 00721157ae682-8b8e833032emr2597897b3.53.1797671809532; Sat, 19 Dec 2026
 01:16:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
In-Reply-To: <179766869808.382735.6722072224640598624@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:36 +0800
X-Gm-Features: Aa3M54rzGZhCpUDXSlteDEYOdaj-en2Jsi4F4G9tFJMMNa8fUKaLj-HbqjtVD2s
Message-ID: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.


Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
