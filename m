Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163479;
	b=2WacSfV5ySVjWmN/QEnrI6/KHROMeY5ZRpR+T32v3nD7fehiK8ZwC/foPqFeqihFQHFO
	 l8nttX0c2C0X7d4ANuqJ//tG6Zu6noRoNmu9qS6HHtg0To1ugNfa1Zy0eaKdeCsAfxEA1
	 DRDOW+jpYWjsTvuMVU2GasTPLsvKQzh86jZqw6J2ykmJPokSdi1AmqzK3N38a1jq32+nL
	 j6ovIhKN7y5bjAk73wTUhgsYoDZjcv8rxAC9TrroHfiL2qgdat0ii7v/qUaWV5V7EjiHv
	 x8PqG9QswBQ2TcBYlfrKAI6dYqV1SWsgoHd+uhwBdWnI12ORvbhFMjdpOYS87/uM3Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=KftcGOeh7XEfzOW+OY5ngYX38ygk/a4CpUSGNSECLgdNt781X6yxkdQEDkgShJYW5/AN
	 C32aYmFmaPDtsu3K89enrO14q2+yPD1hMXeIBZTQ6RBPECSbCfyGc8kAuEFn9OjkudeF3
	 ZwQZPU0hA3Lla6TlOTbPXRqgcwW1WuByfwxQeJgIwXyMtJVFzzgcDTrYwH8Nsce39iV4y
	 WFLXSnNC1vQ+zuBXcKxpWOiSxhNL79IaSoeFf6ZC5O6AUFmcTt410VVMppVG2piIybe9J
	 PEqBHqvrSBV0IlSXwp2RiJIkFkXCJMi2phtorx3qgMW0MGL5gpKBxlWGHXj/Lzs9UNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931E9606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adef977ad9so92382611fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=fa8a2tvkwVoMuEZi2m2D9w/k7b/XsivxYkeLbvEW35QCZVrpfuftHO9Dp4f4IaZopk
         2CrDNEMf0CYkkRePKKAfL5Mll6H0E4oeADyeph7ndcfjLtz2uFZWcxcxDvuW+rJhGgA8
         WVVZlrAHH3O2Ug48Wt7gN5Pet/AZWG1+z3FW43kgpiDBGcgrFLLlbkEYQ0wDtcV8UEAB
         X4LE9LCORz+dKu6E8RARmHR1I8HapPX5dIyI6pjlGraq/CqwqvyFWwofuznm5gpVWLkJ
         lbx/X96v1dLshv3Rn0/RLaGPY95brHvnRHqXMhyvmkt2ysvMj6iFEQttX9royfaXTBA3
         mpbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=47f1Nt22iTDtJUOKtkc7CbH7dAskrtUiXWnpXGuD1es=;
        b=e2SLoxVeaWHVdT0MgZfL1Eyktjkme+OqpbhTDsDJ5sNadN/VlNCUxB2aaTjx61V2cv
         cyejGEu3BaEUzLDmflOHPPustwmhM1Eoz8AzLv9W2/LOLHX6be1w/WQBcbNWVbzena7k
         lQg3g1w4ARDgRhrG56hg3//WRYDlHuBwbUZYGsM+TBFg9QL+TqnmAzTJk1dclom7YEl/
         NrMoBGonNgQCWGufP7pXNQKR4jQdyJapzgslAgrvSS3AjasPqWbkIw4kyrFFXbcpLJCP
         wBWHp8HxeHeHm3mrRpxVGmZBV7rJxYiK907PSp6ANt+J/nQnQeqjubYKBsxKAjyZ0GDS
         rBFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=IXmeMnd04NxEfHERHgX8Y9SA53273Atx044a2Gwz8Jsn+aHSMOS177fpQWV1cU8s66
         3lwkVNJZ03QU9jWlQPQPaDpnW0d5nqKXIOTF2pcV4armuyJ9HeC3yT4soWsLn/Tm0fon
         UzdSMVhqwcUIVUn4xbgKeYFDTsPCDjAqnEpmQNSeB/AiKvONb2PwEx4OF0bAxX3fIaW7
         JOT6Y9S4o6fG0MvFXK9C+OWHKqk8rxhp1VXL5so1865FpYmbDYj/zZZC7EUWOJgdGwbv
         NKvbjxP3OF0s7Q26WQyyE5D8X5iz1glqiBCqCIx79IjUKqZa+4yp13eVYmWzbMoRgJ95
         ozjQ==
X-Forwarded-Encrypted: i=1; AL+hErFBQB+I2g9v2fUQcWdwV4I9cMxmma74fIk9eOSocH2Jqn1k8TauL7D3yXDDjxdqpLgz2dCcs1Pc22aqAPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iwkb62AvpkNMMRk6lotegnPW15z38LmGY9VNBjmECFpPQucB2
	KQglE4sZSiQ+B5/d0GQ9lwUEUo1rqlNcYRd0P+ea6DE2KjC6nnTa4N5MnqYIOg2I9aAfLaWeQNa
	/llUKauQ9k/gtF4IAJCoKIAp7Q5mM6GXdjE/QEj/5
X-Gm-Gg: AZFdTZcd61zFdR89wgoMmC3b5BNnLEqfE2Yo8W2H1VzIAxygtKoWoKw4M+H9mDYD00w
	qIbIqlq88L5EPrFmM0MY4iFdy/g5waFUVGRhJOYtjCRDDqlMQ2H9yXbXrm85YjtR4oOq0l+oUX6
	QNTPFALJBixrXI7D01vo2IbNBQ9ZGW4IAKy7TiIZ2mvu9gZfIyWoL63SHTeUG6CYkhRkPCI2l4g
	UH7nyLwkOvGzIv0wmR1Y6OW70bi5LSJ6/hPLRIl2g+7GpNUXYIFxXw08ablLK3KUnN0TP+av+HW
	p0Nd6E9+o2rAMuxvAfUn9MV1lbes8RFPuk1TQjXdtj0cpsiefbK4wDndL9RCm0/ltO2iFb4HMrQ
	vD8rj/4GGMkxYFHCsYS6W6wntRpiLNwFakg==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
