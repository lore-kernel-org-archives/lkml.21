Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276722;
	b=o+O4tuZPtgnuYnyosJqQEWFTWRVzKPaPY1BI1exVN+Qv+0W3dpcd8MVx/pnddEWbt56U
	 qDdJUcnnW6S4yqvtl75kiK4X1uo8MCnUwFoP7M0S52vZfn61GTmRFqP2e26vCwajVuxHv
	 1SYoVLaBsP7PDpI/VXvtY3tVfSHqQ6ZF+j8zOcISie2gwpzDRaDlHs4YdEWJtVXPkP39H
	 JtnWmP27sv8C2QrNIdd0vs52Dg+v+BcbqcF3kNLRuBv13BDYL9/YYnTqTKVvGIEry1B+i
	 xqyt5hQAQMzT3BTrsXYEWv6xoxJtI4XB2hlAu2fjwSKPbH05BvbPDI9dx2rOIt0DhYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
	b=0jRWntGrxVov2kbcuXWfnxTTs9zR0p7VD830sMFfy9+AqtWXyRhD4MmgO2ykSC/urQtT
	 YtLe6CGF/tRuG5AaEHtXPCc00+aMOyxmkuSiu026ELcqkbmTebix7GwyV1DydrO5PwdXi
	 lfUnGVjN1Nhh2CdwEcZhiKRDvzGltm5NYDZ2NyG6+sVyD5wNMnwFmQA1NULDz21DAn5id
	 UNrqSshdhmAXGpYCBPXvxhmId6SPXKA6DVbvWPqQRhmgPPGptYuLoX5Ne1+B0UhPwAhHW
	 gNT4M72i8qhatAGx56Z4j2SSB62BJDYeQqOOhvrgp/LMa/qOQftOaKuV27vFaZo1yOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wOzF/uLr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAFD606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAFD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOzF/uLr
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b532103594so17362631fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:32:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276720; cv=none;
        d=google.com; s=arc-20260327;
        b=VjTN7WosHVFHxh7PxaYugccp8v1eXQAumOHo5oedhEh397Ps4URn/8K9Rb70FksNp7
         2zgkhL+icHSISYLmuQ3CKTWCDRRjL1G2olZPuVaE8CbgSgMtn/59kIPFJwb0qOjfPje7
         h5CTP71iW7sJ4+JZBaqvCz8cBH1hnfyOD3vPOcvllEWnaha0G2jjrFFrjGmaKmJc0GTN
         fE+no8ENztiJGTZvE+Nh+1UHFuNo8IIwYotNNKL4LHvlf5FN1fZjOecPkN80xDRqakaV
         IPYcu7HV4GE8vhv4rsO8B73kC1IEmW+WIGysfWZqm4uSUnm+wxVRVQD9bDipEY9d+cyH
         642Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        fh=wPCAHChWvmXUDR4yMU8EhWF7Zll2UNZEzfEbemupkJc=;
        b=dfod9CEuSe1LnaZ3Vtpn0TTpWOiVA8mA5lw0JH72RQyAN4uMl4v1/hPJcUeIIFIZK6
         Dt5i9kNjhHdIXe7Q0fDx1CNepgiLNJP945N+lolDGQpnv3TdFLk9BQFSYcgslphy3AnO
         PLKrtHEh1v+WdNAsF5ok6zWTnBW7aPNQcmtgQLi2sqW4hKWX8HB7BTlXXzqqGuO+AIMF
         tZH+iCeLyKVQxuWrPyNHIchCTJ4rYK3c139bOaA8GP78K0Q2KKdNZQZwK4Ao1PdiYmRm
         h7Lb+IMckktsPb/Jmwh6i8RYzEzNgmdfMB55yYM2Xha6LoM+zqvvqwsEHwA684FJb4cP
         e4Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276720; x=1797881520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=wOzF/uLrM3vLw7IPE36qg5d3CrzN/Tn3f5H6QdLZtX5J6RNccKw8oS3rV8Bit+VYps
         RbXNKAh9R70ItPiM8e4mQYSSpx1orf8ZrfEc6t8WupyB42di571Srb37rKhC7Gz+fCIG
         9ROg6uE2/fPdWmZtYrgyW/vaCx3ve6JhT81EsEAHrLXrR2iVLvYtP6C6+hAP95RoEQUS
         hXBMrtdhCt2uCyRPpwaaVu9vYmIjKAK4+2GLIMJWDFyD2lesesBfKhnFtjc4Tz/LimGZ
         inxwwrhoJy4CX8sX4yBMvbr2FtvO6T9nHoyUW3uV8ZN6UrZUP1XflwnUFv/FehlnCdNn
         Wwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276720; x=1797881520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=MWQJyXDB0qcS2tGlcPjUMp+6C3PBP6r7cw81kY26+ok+GJ+vIfOOc2DbHyRWzX8pna
         q9NidXuJZIsva7CS31BXnGt3H0yES3+KZE2qRht+pnprUfAl3eui40GcktX+5dpRy8C2
         Dw0bqRxkiPoHn51ufVRBOa9apkmqqDr9PvZ3iS6xwUszGs0pOqOLEilj+ixv9rIHgVu4
         YTS0K9KGgAomvZkpC4p9Ye60YgQcUQjRDJgwZj7WiRTP+VsjmCPH6Aj5CRY5tUO5fV9k
         czfuos4AduM+Nr1rM0vMwBNw7xV3in83MCG3aWPQ9W9sZrNEntOuBOVfGjwpU2/yICBS
         dRfQ==
X-Forwarded-Encrypted: i=1; AL+hErHu7NQTlOfKpXgSO+fMRU8YB1/cGaz3lMhj5GqnMt7hgZMKejO0zPBf4Be4BuXdp+3+SC7hVw3GdfF+8lo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELaaEn/ZMqUUV8+lxmUUDlTgZMqYMJdJoAnwX0u4K2jfO8bRuT
	qJpHrsG0BnLlzGDgPOrJ6B8j38djXX4CaKBm7Y7vZmi2UY97i8rOYJToHS9Rm68WJm3dTQqebRl
	nHk2nQtxb1ra8700HSJWecTqIwHGtZ2c=
X-Gm-Gg: AZFdTZelG2DWTCknyyxlP6qOD36N5I1ufAHF1AufghQyd+Djyg91Rp4O3BYkktgPtbl
	THPkk5GorhaTMQt4F640PUjKooQUdABj/wJqwxMXgWyvTkFm6KTdFihGcjhclfSeoz+XBaR0acY
	qSqJqYuiMWGw2uLX19OVE9MoEiW3M4f6wfGG3l1JZsyIahw7atIH5JMc9GF9raoy/GEzhmXNxDP
	NnMtpOw2XXDji6ZkXuqvJT42LirEIaUnqOtduCQPBkSVnhqmanjvthdXwl9nj4xIfim/qpVMkBe
	8VD19YbkbfoQFpH9lpTqExB41e6eLuCEXb0cAtnH1d77MVrRBc4rYxfOmV0Dfqcrp9YPQU+UvIH
	qpcAGaRBWvDy6ubRxk7cjvqfB+IlqmOlYwUdJ7cH85MJYy1U8atBQ65I9qPPaljbSRViCbjXWQe
	+pKLwCkC2EsXRPwPw05DeRfYSRdFMz1OvIC9NmfZiXpLvGBkCUx7nuxynJbjnBpQQFrgMs
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr17501121fa.19.1797276719851; Mon, 14 Dec 2026
 11:31:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-5-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-5-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:31:47 -0500
X-Gm-Features: Aa3M54rNh4UJ0nX4avBprwS3hzauA_Nd3F05uuX6drfkAh4ltGK6DJ0JE_-p6UI
Message-ID: <CAEdQ38HTisdw0RJOPzLNP+9fWwZH2J3ZqWBy7O8eaGK7WGAkHQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] cacheinfo: Support higher level split caches
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> Provide support for higher split level caches. Cache the level info of
> leave when traversing and get the next firmware node when level doesn't

s/leave/leaf/

It would help to say why existing users are unaffected: they have at
most one leaf per level above L1, so advancing when the level changes
and advancing when the level is not 1 move to the next node on the same
leaves.

The iMac G4 I tested on has no l2-cache node at all, so I couldn't
exercise this, and I don't know whether any PowerMac actually describes
a split L2.
