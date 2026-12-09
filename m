Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802957;
	b=zbrLbB6iysI/YNDP84+5QZDEbfpsjt2yrR9dW09dF4PxA4rl328WlHiH80YyzXLGUV05
	 EakZDuBS3kFASVE3yWSOjoDk++VzBBHrRoZ9lTScXhc9rV7EF1KR3DxWzjh8s7cz7nIdf
	 FhdFKewxTfCjiQ2HID9YC+qW8IUtKzM0I5YHPOzb/FuqYLPrkWZT7K7mshnn5UXXBfd/+
	 6XeNdro+CJpJmDbVNPEt/NBBfOgGE8A0dYf8mOj6iTn1EEYw7KhWejFU64YXkR972dPvW
	 6WSmo53NmOPF2YG+8yHU2flmQm7TXIiB31Kw4v69FIGmLGMWJ0RzNTNVk+GiqlXQKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:Received;
	bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
	b=KyM9kyHb+7aC16Ugh+pHKBxRUVFonDyTbLa3f+gbKKkFgfzABpCKbO6qJkFDN0KDxHHa
	 LzF8pO69OIQfoB/7vySfBrWV4dcrN6PxgUY6fKpXbT25cl+pXDTTbySWY0THCGzQtZ8I4
	 rAk/z/ZPSSA05B9PT5kZOJbrL8+GhfMHIbn2XE2AvAyZlh3XqLsuG99EGfpyVMUIY5TzU
	 uYXSE4XEoQy06wTe+lJx1279zIW5bv9RvYUFHo66/khZheGyoOWqUihdplOqo77hhKXpC
	 Ptxdm3U06YH00/kHoDuV4MTatqQsec4/LBHJjZMXqNjZAC5N0iZyOwawyILhwEMkXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Jt6hR3;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C05606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Jt6hR3
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so348144b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796802956; x=1797407756; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=R4Jt6hR3iUzpgDzorYQTCZLsv+u0YxpoN5gaKlb4XCD+OJ7F3PCdQSJsFL71iFNgPw
         aUa0U9FzBmys1Ks4to5eWoCZ5/6J+LgFXv77psoo7P3Qu0WBIxmDO81zsVxG5PqTNJXh
         NYsRrrOCfpjbpddoSeBfwSJYzjXCU3IruzQVl+R0WSiyr4ZUA5AOTL8gOtuof7fdQpnp
         ozLzslORF9pQasofnpm8qAMSrwvMas8xIbOgfWGCkEZnJCE++o8VFWN7nanU+ZHotmCd
         vSW13JtqG9sl/TGL1IWWJH3XWzwnSHNRX4TfhTv+eGAWfjz+0+8OM+NY8aeDdnEg3QIH
         hASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802956; x=1797407756;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=mLI1bqLgOUVpPAvuC/W7b5aOwmwUuYanfQHMmImNLR5C65hHlXQWFEJUk23PutpaH2
         xbAIVhjiyoVYrVuLENAUylITn44VBDbYW1ig8daDb4ogOMOBn/AuJtXoYPZyqiWPgocn
         dgg1nb8aROwQgxwlQOQqmkmCt8W0PmJAz6SxB+9nCZPCtNuArD55qWBYLfsWyH/op+Ir
         WhAYF4gD3Z8oZxeGOyhdIiXR/7pfcJejKZps57pM0tMp0NOqf084VFZKobkxY7nAbtlR
         etOLk66Ie8mhxx++fUihner4SR7dk89KmU3R4GCAFkKGKnyEF2y3Hig6Kb7Vp4/B0HOL
         hnrQ==
X-Forwarded-Encrypted: i=1; AL+hErEGaJaC+VSX9K7gjtBCUNBHngaQBZNVNBkgF+HqPK+9/npzbH/SUy4eh+c1V529qH7lvhMPZlvrqpfn+gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3m7ffEMwGEjm01A6OwoPdDdw/2X53kH9OCdkC62lG9QegLsYS
	IELvvI8y+6LgRH+H3SaB5FuChG+sIhmEwXDNbi4PkDNzlceEmyf2vScqXx17m2W+VA==
X-Gm-Gg: AZFdTZfeVAyBGl3PwjDGRwzHipI0f4KdfGCaMRQpIPBv/HaSl6hIKbKHUM+zmZr9dmC
	G67iiYtwd43j5/6VLi+auOpHqT5Gt5UGPCE2sgOgyrE8BEdXtNS7tti8odNinPk61EgyartJMk3
	COa2CKnwbWS8p1AFjamsw5SjO+yQd0o1zErbSGkDtkMx9RFz2PkJMYaQaX7W15DVLIoL2EZSRoX
	Pf2Q0wHCxGQPWXs01BM1GNNB79Y0a19PRTbEv3i9mKXlPfc+5KSZmCe+zvPCfZPgXy92k4yhobW
	YGMNxN3MB63LxwiJSQdyo6gAsYcDR0eAYku4zfI01EUh6ItWdNb6I8T9ulBvn86eQzsrpi1WVn6
	Qta0A3A1quIsi4Da2LjeHXAvQs5SGfLducz2HSw7o12piNVr83IztENO67LJ+9y5KZpIwRxrKTy
	8PRyVcYnLNpStjFGH30bRm6G+fUxCk12Kj8SeLqyVxp9ABM/Gwy1JtZu9pW+uMLOGryTVyBMVhw
	wK+wuTpl1bTjN6em2TyCLlrGr+9CGWmO/vZ4KIG3ckiuj9YhywYO1Ws7URawJ07JAGF5kO6sQie
	Y4oW7G2COPEH0IQj0KbNg0DQY3pVIqpiWyJsf/DGml1b0E6ps6fzC6OGCvHFSHIkkBt3KSc8xWg
	zxfaJkcHbf6RJ3ZgnCE7hdVNMowYcNj+XnLrhPCu/z9jpZ/8xjf0YNdQCTFQLVWZIszv96mRs9Y
	CNlZPa8hn7i7E/hxC0sZcU75wiLr8WIme5
X-Received: by 2002:a17:90b:1f8e:b0:3b0:a7b5:c046 with SMTP id 98e67ed59e1d1-3b86f7529a5mr2497318a91.54.1796802955170;
        Tue, 08 Dec 2026 23:55:55 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm1191046b3a.38.2026.12.08.23.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:55:54 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Tue, 8 Dec 2026 23:55:51 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>, shivakumarmar@google.com
Subject: Re: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <CANLzEkts7y42ZXm+YqM2MvRqZuXSWhzSpope_PYvje+vfrztdw@mail.gmail.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <20261207074915.918809-1-shivakumarmar@chromium.org>
 <axkGfaoLRS2avq39@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="emE70W35k918i48U"
Content-Disposition: inline
In-Reply-To: <axkGfaoLRS2avq39@google.com>
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 23:53:56 -0800

--emE70W35k918i48U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Shiva,

On Wed, Dec 09, 2026 at 07:45:38AM +0000, Benson Leung wrote:
> > -		goto sop_prime_disc_exit;
> > +		return rey;
>
> Looks like you introduced a typo. You meant return ret; here.

A few quick additinoal follow-ups for v3 (otherwise the code and commit
 message look good to me):

1. Please make sure to compile-test v3 against chrome-platform/for-next
   before sending it out, so typos like "return rey;" get caught first.
   For a quick single-file build test (keeping the tree clean):

   make O=/tmp/build allmodconfig
   make O=/tmp/build -j$(nproc) drivers/platform/chrome/cros_ec_typec.o

2. Please send v3 as a new top-level email thread rather than passing
   "--in-reply-to" referencing v1/v2. Keeping the "Link to v2:" line
   under "---" is sufficient to link the previous revision.
3. On mailing list replies (like your reply on the v1 thread), please
   avoid top-posting and use trimmed, inline (interleaved) plain-text
   replies instead.

Thanks,
Benson

--emE70W35k918i48U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxkJhwAKCRBzbaomhzOw
wpCrAP98KVx+y+svWisuGoDt+ofZLrcNnHQFYaXYrm2pNQlsGgEA0jM8+sdBgG/m
UH46yLkz2UMRveXE3kZMUvoFyQ5k+wk=
=lufP
-----END PGP SIGNATURE-----

--emE70W35k918i48U--
