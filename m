Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=NznJdjRfSrIjUxTuH+xyzzA5Zl5Ko0XuER7GgKHpHKSHcAtRp/Ij7V8tZxI13WDiX5aP
	 HZxdWrYIn4BBlWq8Tdgc7see7nSc2qasp8sWvnHx4QxcHcg2OtDNXr2mSgOOXQ6ouwqAz
	 qfc/XN5B0nFLhm1OB9cdqFPDCvOmrXqmKD//HFgedSWfAyf4LC+6r3F5QO5oLavMcWgQw
	 inNa85g+0sLFwDugqOdkF28SZUs8QR8jomcqJZzueN3U4wuDeosRBck3Tbfbw8GX3ncsK
	 8Wf7AtRhsTLClyW7F8zV3nOsHB0nzpAMXxmmcZicsnU9NBCm2DK7MNFG2VrKERxyWsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=JuVkLS73B9lzaOEd6Foqx/lRZqMCHO8AlFoleLDkRzvJ248XVoFUDzHQPauhbafEK1MB
	 mKIZEsr7sHpPDGqcyBDoSVwUyi/PsYYflWm9yYAutiV1kfMQoThJ8KgngS6cPviaLGyIZ
	 vrqYltNy4vFauTH1bSzfFA1LUiICadDfzip55wcSekWyLI7EdXsVnrFvCc/ZlFCR+yoiB
	 cyRXKzpM6SE/M+rBjWBwNq8PypITkdv8z+AUdrDoal+bEKgcO1fJuGHKxm/EgbpfE/hX/
	 2Ppsa0P6nTjMtQRLJRxudItGY3BvC2dHxb4lVaUIBK+PTZ15ILAjcqPZoGvjktyjbdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560369c1dbbso3111cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=YnXbWTMX5iMDoa8Fk9iIegbDS9DOnUWIGKNd4ytwGEAJIPQm37Qdx/j7naLGaaYax6
         2mhp7FNo2lqUEQJmXzdzzta8w47yYZ7mOKvpTil5itKNeSK8pCwkA6s3+rxAG4ZfMqPF
         baS33U+MADDg55YiTlCkr1FzlPQ6OPuT4OB1bOZ6dUprpQdMeSdTGB73qkrRYP/n9/v0
         ak2Cp7xdKWCRPNDtmSpusbcASlaDUWNvu9eCACHLCGUlM7EtGX3krnNA+djfy3YbYAHT
         RpNpSgnsXhgTh4j7OoKMOKr7yqhNiD8qhapawftZjYSUXAbwQplm1H4S5xJijqNTEmjN
         xRqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=cglrZTjyQXUPL6G376nqIvI9TPAfMyD0GjkdOer7BHA=;
        b=aNPVhrh/yNvDJxI1/Uu8Czp3qRUkddt5h6xZB29l+YE02EsVAj77nYVzMhb5PPxk5N
         sqVmHmrMslDHQVwSyJuDg8YmPJkgf95i+yIFHYoKIr4vVpjIUVZzAC4N1z0q2gMKejEv
         aL1NYkVuzqlVrSa+m1aegtByIKgu4SLtzHZAlqgAboYphYI/FjlR8inIMRz71KD8mes5
         WzCeRjy5KIu8Qwi0NIYxKYGtSjctv0KEqBnABG1+wb6aQsOs9c1ieyZA/K9KEOcaCpwf
         QFTurF07k5i1ALg61EiAt8p0tKKerqUN2Zbbo9A+aejg7YdAjAKm1bmdElLjNSpj9EIe
         KG3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=n/Jcsu3GfgKt3bhFPubEYqCQ0TozZDLBojWue7LsySDNqXjsbr0oc9XJRbmz1IegnN
         rmjHlVZyX+SLtUE6fCcAW1XRgm4i4LEMoa72NZQ+NGyFXpIWvgElV0E086QTHQHmo9a6
         KWuy+2FkrGYzdmriDW2BRHdnBrlFjQVbKuwA8r+XO+YsipPHVyFiqihn9LY5UijJgmLO
         Ez5+6iVO2XDnAQz1qy+0jLbPKiGY3Lpz0aex69cN5l2d7tZoxxxi25dAs7btRw356e3s
         o8fS7LV2Jvap4Wpa2AfroxzDfxZoZVFHcMBmDmYwlL50OMQIECZ3uhTLWKzclYmS4wtG
         KodA==
X-Forwarded-Encrypted: i=1; AL+hErH1CQvNB/PjsS1cs7LrMIXDjlIJtcrTWnu5FEcBBC8DIEEbr8dlxT53UQDkz5uutfLaG1qYMgqTCKLrod0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuHd5kkOfcTxghgwcMN/Jnx9B3sfrlzKpyDWBOhXUq2b9MBQjW
	UJHRfxdhlOzdDdItBEnZuPGjUgFR8HAC/K/1M9YpuMZoGldEtV1/6E3LJ+9uSM1PVlyjExezdAy
	wAF5TUA60JoUy2F8ZefoXC7u5z3wzK0ZqRew/JQVk
X-Gm-Gg: AZFdTZfJw+Hjx15T4hkJ2iV/FE+YonipYgd26FDl7CiOVAuIR3TpzBODFhlxjinZvMx
	gNWMRTLGOeCBmRxtbDMjXsCxBWfvxvrgp543mRu/xa9ONCLmC38ocrE4dQv1GkMm2HTwpvn/F4v
	4f9vY6tEVWPV7PksjmY9QUiube8AOrK1C8cLJwIXD5uOBDxYPLNmoukRZaGEFY/tmcDnp57g4Lm
	fPgBUzkjIhWOPowxIraKEWMrIEwqgJ8gCvPGnIBZa87uC7k5t6lqbH3gi547P/Id0ZBTnD5f6pW
	tcQOtX6hSoFv3WShWIhpfhEVj4jeIj98Af/ZLA9ca6E3DpIZZHyTr+np/ou9/yiaLVLaENs6ohQ
	qL7hwJ2I2rbjgj0N8QQwpTpk9lSaSmnxA7Ch5cZ1k9iseuZjZMkVV93TaXvA/TfqgiYgQuk9pbp
	hLCCn7aQZweDH+
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
