Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571673;
	b=B9HkV3YiM+HJfMJm/bvv21Ffopy541pFL+OBpzTz1CAdPm5idGj7A119Ro9zC56rCDrA
	 0BJLFbYYZ74y5gvShh0qCNUOSGh4M9uUAjxlarXAJFu/juncQBd+31sG+8FdRDzGUps0I
	 iaZ/oIkPZdrdsOeSdIRKpoaPhWrgSuciVM90ItpHcvC80kndEciBLoPGwXkQ963HTF5xp
	 jDxFX1ALXC+8SfXLjb9aZjU2PsKhHOrR8kCVQcYUkv5T/GQ9ZsAS1+AHuMQ6OlTxD5qfk
	 RNJbTm1T0zQQCAfJMtLWbi4vFyOzsxe5+rXQF+xbGwu1E7b0cw6Z7dXGgOhhZyGmiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
	b=uR1oQj1DH9heo1M+X8j6B7RyNSlihV+JaOAfX4rrwf56+VCA3CgaqKBIGWBQZluOEOAy
	 4pKv4ZMhtW+cf4jeALhXQgHnk4GWeY0oXB82aLf8dQQaQ3UZk3OE+m+Z4VQHIoYRqbPdF
	 Jm7FB+ri/1wBDwb2ygL5Tw5xLwIKpF9knSoSXGbhDkj5mqbyXf4Q0y7TrJyCpPPIIV/eb
	 PKNHTTy4UHYGa5aU743UWfn3QAxBAtpuTUiZ4Niq8xLFUqfJlCzqNm+qxBqMZlodIeN/h
	 Zi3mTO+qdhDzNSjV852PM5pdrtFAIO5uH8gykkSn1oGr2YvsLQ0tDbHsJIcC2q3Eozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5zUWdSc;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5267606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5267606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5zUWdSc
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9247ec54d55so8661686d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571672; x=1799176472; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
        b=W5zUWdScE2cnKo3qnskETZqN4Ax6YR+77crvqhvFP+az/EeOh9YnHciriQNaph2aVV
         sgMlVF1K+ydl7L92iqD86S7KLWJUxe9bhbNG+mD42Xcn1+qgML+DtzXHoNXOdoJDT9B1
         LTz2F7Qhwgl4N9v6LFqzZa5xcJU87Uj3/xiKF6LZunvXbH/dJYkw53QOGkHafsDL8MKo
         SKcDJp+yQhFXm6dI6OKrTDAKUpiz3b+xsyc9JM+LB9Zz1wn12sovJDvTJAvwje232mIb
         jlA8UCXwFPKqPWqQlc4dgyGFHjFPUSD9Civ9gOTTRtKjVjbsAQ1FcB8UXPFF0yQP0Kq6
         /tTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571672; x=1799176472;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
        b=EDhW/FxwrPxP1hqBpYWQofnh3FA8wsn7RL+Ca4DEEiWvHQBgND1DLoioRvcvNa+uYB
         FS/b9jnxymN3aD1xsO1gLn9MEDPiD4wrrqMU4esHuJ6vUgzmju0Rc390QaT/mvv5hmCW
         ZOMpEuY3TgrHHIEvcvcfTWRt9vrC8yW+R14TR843jsn1h6EyhB9eMBTA32YmJC2ZNeFY
         /BghmO+pP93Yzm4bdKDo4DaweIXIf+wZ3VeIr4CxO1FGq3Xqae/Dvcrc5mslP5+y02SE
         lNeq/NEBiIpQNS322/FAmBqdnKXzcuaSv9qMS+4G+nDRkberBuypTCFCN+bgqC6tAy3q
         vd2w==
X-Forwarded-Encrypted: i=1; AL+hErGcGNGxGEpOAdJS6A3FKVceQlF10aerHar2c5ye4EEo3DB/5/q99IMj/1GVLC8gnDjm3Nlw3GXy/YvMuzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHchef1PHkfG8T67x3KMAh5r7ljLkVQPOsT0dWzceR3F4tKoTRb
	sHReg48vdgvBFC15iCsswtAfmajWp8EpHec3pVWB40468kQcpWlu/2v4krJ9IKXJ9yunFcHATyg
	P5z7AvBb2aA==
X-Received: from qvjg3.prod.google.com ([2002:a0c:d7c3:0:b0:926:5ea6:f3f7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:310c:b0:926:508e:78f8
 with SMTP id 6a1803df08f44-926508e79e7mr405257906d6.26.1798571671702; Tue, 29
 Dec 2026 11:14:31 -0800 (PST)
Date: Tue, 29 Dec 2026 14:14:31 -0500
In-Reply-To: <ayTeBgM2CFKaeW-7@fedora>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
 <20261218015817.2859365-3-baoli.zhang@linux.intel.com> <ayTeBgM2CFKaeW-7@fedora>
Message-ID: <willemb.52c5fd72e915@google.com>
Subject: Re: [PATCH net v4 2/2] bonding: cancel the slave notify work before
 putting the slave
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jamie Iles <jamie.iles@oss.qualcomm.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Simon Horman <horms@kernel.org>, Hangbin Liu <liuhangbin@kylinos.cn>
Content-Type: text/plain; charset="utf-8"

Hangbin Liu wrote:
> Hi Baoli,
> On Fri, Dec 18, 2026 at 09:58:17AM +0800, Baoli Zhang wrote:
> > Commit b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before
> > freeing struct slave") moved the cancel of slave->notify_work into
> > slave_kobj_release(). With CONFIG_DEBUG_KOBJECT_RELEASE that release is
> 
> CONFIG_DEBUG_KOBJECT_RELEASE is a very corner case. I think this series
> should be target to net-next.

Good point. Since it's before rc1 I will apply the first patch to net.

Baoli, do respond to reviewer questions and optionally resubmit this
patch as standalone
 
> > delayed, and by the time it runs the bond may have destroyed bond->wq.
> 
> 
> After kobject_put(&slave->kobj), the slave_kobj_release() will still
> be called even bond->wq is destroyed, right?
> 
> > 
> > __bond_release_one() queues the notify work while holding RTNL, so the
> 
> Do you mean the slave->notify_work, can you explain where it is called in
> __bond_release_one?
> 
> > work fails rtnl_trylock() and re-arms itself with a one jiffy delay.
> > destroy_workqueue() in bond_destructor() does not wait for a delayed
> > work whose timer is still pending, so the timer can fire later and try
> > to queue the work on the destroyed workqueue, which triggers the
> > "cannot queue" warning in __queue_work().
> 
> Honestly, I don't think this warning needs fixing. It only appears
> when CONFIG_DEBUG_KOBJECT_RELEASE is enabled. And the notify_work will
> eventually be canceled in slave_kobj_release().
