Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045283;
	b=OcTQjK3H1omANWIqY46Sr+kVFVNFHctkzHD8vYgmN5ZIEl07zrg4o3SNS9PfTneCDRek
	 PkHF2tlRWawMIiH3ode6rQ7fgDyta7LLR+yKLBg0ttx/n6j9BsFJdGYzzk4XrlgHCB3e7
	 IWiiui24B5egVfN8aHCIAKO7A9fGZfbN1oo48YmlAzn/f9WBp7Tdy2dK1DBHRdcXQPs0N
	 dXKUOOm6k+EMB4LOSp69u2VsAQ9dB743UpSYfx4guRZLgXH5VmzEYCoCIuOBBdSkLBsuV
	 xdoOgggW3ZmdaWMii3IHgdH5TQspMpFDX2lvAkdl/GWmo1oS+CfUcWUqf21ovdBdHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
	b=ClgpBB6I6mEvx+sUK2JyNLxrDylVmEcODzY7PUB4NTa+31AyXAyzPRlkqsiVSBnnELqu
	 70cXhfB4MEYnp6k2x77Q0T5+9Wivw8+AnpFJJThEFh75F7YSlPKBaoDhH80jQJKf3ARq3
	 U9y9RK+qRrABBnHMWrA+uvCTVGr0W0Dd9KpFEM3cKKOOa05X12vaPb1g+oHXGDPvEHGNC
	 4IcoQOofBYTQZHl5zp0c4Emp8nf4vPbRNZRmZKkFaSkzaijgTEvzWiinqtyP3SMMOdRqS
	 3ykp7p0HOOPBbLMWEezjG3CBVseJ6lsXxJKAW4AYB+2tcTrKRYtOgpmWYsceM0JFb+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKq3cTfl;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A44606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A44606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKq3cTfl
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so18061710eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045283; x=1796650083; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
        b=HKq3cTflogcY5dm0ynr0mY1Kz0h/sNyunWahp4tgw16gqz0yMwEuFAqz4mMT25p6mr
         /jNFGabjoqWwXpVdY1Y+9jJIrtM0B/1Ih9/j5wCuZk/pBkbLA+hRo2GFIRxDctzoM/JR
         vCYuaNdW7eBFa+rXZMGZSHMpjiffPrZigRaaczyNn4mCObN/xdyG7VTt65Mqu2JSuAco
         XGX1Pq8NGQL8VMv9uV3j5lM+iDSaNglukgV/0Z6B+249SnFwsf7jVIY/bUWD6yAlGsPQ
         GDXM3mmZ47XBz8ZmPtevjEei4ci8In0c617kZqshN0uul1jhuALk2iKHWSHy2hECqG3Z
         ECfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045283; x=1796650083;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
        b=xs7VP5KZa9GUchKLqNdjoplJA/0YQ2GTEcKgmt+5DNH4fNui2KgadNEY2lVfS2J8QQ
         pYX5m4/AjTqOnAeXhAifU81U9LkrFXDK5i6pUZ4OTtGe+a5z6EieczQdECS9ZBfx4Klf
         oxx7qt7mwTHP7sNxtp1Nlq7rrmAU29LsoGTWkO1AyXrTmpABC5ga4foW276paGeTARMg
         KTVkaODJOSkZpMylK/2A6V7qyywxHMwQo0XijERffrTvEq5HYKhvZK24x6nucC5uHZBB
         Q5PV55r7lDPqzvE3aT2baB/4Srynu6l+B7N4BjUMjFHWzvhuG6g6Rqc8DCsVvPKi2nsW
         CHjw==
X-Forwarded-Encrypted: i=1; AL+hErGDszFnEDn22izq+/vftSTtJJsqLrds0lTingvBCBUNZJILi8G9pmtS9ZzKs9MPJFtRjWuIAaHd2j8aryY=@vger.kernel.org
X-Gm-Message-State: APuU4Z96CVHjHeeBXgBbvALjbmDQHlBcPbxeOQLgXHhcILb06S9oa2R5
	1ZtRogLPszpBA1TJuVeNtLVn190bhYn63gQtm4rwdzvqxTwu8k5g4vg0
X-Gm-Gg: AZFdTZd7s1H8BQEgjAYtu4S+s+rNAojYt9PNZ27B+1TaIddpy9uKyko0usmnQcI/ucP
	96/Fbm3PSb6i6MK/Afg5304vBfZyAYIj0HWWoIk16dL1KBqYtppiF6XxB3WPPdy3sWjX7E3Tv2d
	E+5SDT8RBAiLDOuLSJW/l02VtxQGjc7MSxRkh7MzI9bxcbdtVVS54k01bQYbuuoF5D5rvdvQ9Fh
	pYNrt92Qn2vsy0/t+bMeTECJi6MBCDGhOJqTm8J0Q7e8+5Qy1jNKVjfrH/jlF5LsFVspbTMGHkZ
	t1z+TLr9Nm4i1RA/Xu75Bz+poZ6HdC0QDNnhx01JadR9K3oE7z7aWjlw/TbbQ4YZ8Zpw3fw1Th0
	YYjmIFXDNc33udU3tOqS5osHQa/jABJz3ISofcceyYz4XaoTsaS7FLZf9DeGhZlOnvu831RiFvt
	mWE3/7bEZhn35/M9dalem57hL6zyh2ETtC43IrdVqhCVHYndx9ug2tujl5efOAlNWcXQyjVqjm4
	Cb062/P/7qJR8r2RraaCP4QDooh8Q/eRsYImSjzhzqaUmAL0/BSSiX+0qVoO619YtY8yyt3QYM/
	xqfU46n293osHAa/LHXFyt3nNlUKeF6Te/BM4DXUzi9p/COOJUxetvrsgX+c5e7baQpxKDjzwtL
	zYP7/tplJZ9XiazyFs7qXXvytAQ==
X-Received: by 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id 5a478bee46e88-3856f8519d9mr32616498eec.14.1796045282568;
        Mon, 30 Nov 2026 05:28:02 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm67187812eec.18.2026.11.30.05.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:28:02 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Bart Van Assche <bvanassche@acm.org>, Martin K. Petersen <mkp@kernel.org>,
 James E.J. Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stanley Jhu <stanleyjhu@google.com>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] scsi: ufs: core: disable exception work before removing hwmon
Date: Mon, 30 Nov 2026 21:27:57 +0800
Message-ID: <179604527753.2078146.17078942026387111471@gmail.com>
In-Reply-To: <da3cf284-a0af-4dd0-a320-1fe259a39225@acm.org>
References: <20261126111400.2828356-1-shunsheng1218@gmail.com>
 <20261127072503.3922964-1-shunsheng1218@gmail.com>
 <da3cf284-a0af-4dd0-a320-1fe259a39225@acm.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Bart,

Thanks to both you and Bean for the reviews.

You're right -- e88e2d32200a only added ufs_hwmon_probe()/remove(), and
322c4b29ee1f is what actually wired ufs_hwmon_notify_event() into
eeh_work (with the broader missing eeh_work teardown going back to
66ec6d59407b).  Since the changelog focuses on the hwmon UAF,
322c4b29ee1f is the right Fixes tag.

Martin, would you mind updating the Fixes tag to:

  Fixes: 322c4b29ee1f ("scsi: ufs: core: Add temperature notification exception handling")

when applying, or would you prefer a v3 with that and the Reviewed-by
tags?

Thanks,
Yaohan
