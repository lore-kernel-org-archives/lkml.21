Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=5OF1OChtYFMFVu0F8KB4rmRFEtt/7Ui2xetmB+F0afakQ44ugElAJTlAw85d5EJTNHLN
	 glIEEhbuBbZXIRfnzbfF0E4z+AZ9NTb7copHec+lONstpVIaiJPs2lyGg8CTxVQRmnZfg
	 iiFFXIsVTfyNqWDx4+Dp5GnWtsXpgD+8bbcDZth0b7atfmW9oCZkl98hU09gqRJl3OHpl
	 pm8DsogQXEXvumQnRhtle9SNadtwnjkNTzXTW345ok3nKmrnGK4f87Av7a/D7YrAfITsD
	 fLJxV7wXwZFKT/P8nUSB3APC+67t5VkL5alqiegyfUJnqj2eqyjMU2WsXt8dbIyEtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=DizXYciKPYSkHe+gw15gfnJ/Y8yP6d9SDoV3CmTGXf2/KaUIlotdbDwvw+56Yx1QNOYy
	 aciW9DPd3yq4EuQEbP+3h0sCHVYIYrwjG//a7LNE80J0WOzgv3ZQF1a1MydVrD0f0bKZg
	 wClx9ws1GFdVOyb8bjF1AJ+DiXVz7mbz9SoElwcejFAKnv0S2v5PeE8AgbrpIs9WMHwca
	 gN9L00zvnkSe11Da7y24/EbC7k8a+bSn+mcDS11i0WiZN+mcnhJWYOGdYJ/gcQ6iyWcnG
	 Hd3rofXi7YgSxWFr+rLLfuRR7p6E1T6xQxH8PanaeMSMuPR7CUNaDF8PmUBs09xTpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9832A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9832A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1844475c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=PQh/ePL4atnXTJqLv5rSfhg1CXvAj4NBMDlCO4N0esalADWmGey8K0iMDJOGOFJXBE
         YDyGSOJ69Ba9W7s64IsEyBQbuCIlaa2GnpOZKqlKy2r5FQjQc1WALpGmhwHPeMoBEQ11
         0N0Jzd5iQTkd0JrXeD1vRb67c4P2GxtoA7yxQ4xW9klm8FA6ZDl4bxdFUyRgWTskiDX5
         ETjk7HHAkIBYBP1zwYLop1sUF8l4ZZYTlT0ree+5zoBdPV05l7+gljkqfaFPOPzVVQwc
         rj6nmWi8QJsqEzigfj74cxmdI9IiDAvDgUhVmSbDCCfFT0sql2n1VMHqOtn3pLiLZUZ4
         hgDg==
X-Forwarded-Encrypted: i=1; AL+hErEP3t9hwuZpAVn4XoC82uvVXB2jBaJbJ0WWxiYNyDS1HcDatkmd4Mh2kmScueN5yxcBLZqiprIZBTPUg/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CR2yvP5Wic4UKoeeiurSIKiRJkd709VKXcj2UqQBENq1kS/Se
	iYFtROopp3Ox/17xPP4jCY2GRUqE57inYHhFQkgz0M6vB27cu+3FPZh9ZNlgTiw6kg==
X-Gm-Gg: AZFdTZeSaArHKQl0+wsnBPIpqSDQdaEiSfWqmUtDZauEYOP+0JD57gM8VpKNrn81PeU
	o/eoNu7gD5U9W6clOKNBEwjMULI6nRkbR3tDSpIVjjV79RhUCnJTOZNsu10TMYVwsm+qsJvKoAK
	t/i7VW+jIt8mImk0ynquV1RsWoeXjbGE2Ot28pNgLRahnhenGBN4ZAUS9G7a3Esm2DRK4YEVqpI
	H7a4s8H2pp8NgGXQeyHF49sMDoxDp5xadXHTFwWYQchGpt0qxZp7uAhH3+h2H97ullXwGOqNJtK
	QAr3tWILG4l2euKRKYtKuaYKzIoEQ3mJ7mYtFihZ1vcT/CyzsYjRpv+fZ1CLjR8hcNz4+vX4vbK
	EZFGWVID3A1gkeJIX/usWTjZNrcrOPYl62/3b5x4Bfqq+9/qEQhCslSnUp905izdQm1sPXh+0WB
	UgJANFnssaxv4xFOmnNypjpvdZOY2isNohLVGjp/vAY1kX9KmjmNfW90dCConF1TcFUw/cUbwGb
	Dn24onhP7rYmHt6eEFWgXQac9pb55iFiBuyFDLJMzenafV43RAMwXr1FIqiCCQNU2UIfncWIQQ4
	tVOBvueNeWWZYevNno4OKZF/3SZBnPDaYquN8UONOb9GqaL+jHrGvBxTvM6JYTw2bnsqbQ==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

