Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402282;
	b=XFo4hUPSNtALUEvWfW/PIsjWNJwrLBfEZxU2BNYCz3wM6gJlxXeJdp7ISUSIWvcleGQa
	 KxgVpR0URDqoREmcs+gYpc06qcN5Ypdp4A1GO38GDuDYpfNSuOV7eysE3H2SmWzPxZiod
	 AysE8z83RZqlwKBt7GhkgXFJDTlBF1L1Dct2/HiRpAc3aqabPB5ez+Q4Nwglx0cpJxIEW
	 6+AMRjwiHF8wvU/5NdPfIcJLOcLO1+XQTP2bbnxPno3oTV7qodnzZDDDiGRnqs8b430m9
	 2j3eJpynjJUu7jfzfrRIJOPCwM9oup3QIeHGwy/2usJIEAjVZYuAQerm9Qe7savFE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
	b=qc++6Hw5Km1ph1MNS3AWNkOF7IaCaSOSU9lCrv4qpWdFZrrAXwv7SE8YsENon7aMSdZA
	 0nftoZ6c2+lIihZUJmc8jJfPIXniOl3aZSm64KhJpvK4krL1gMrOLC1CcrgBb1v6LSKhE
	 qmZMnssEp6RRzCm5inVihI8mL3Msd5zc6gCXg+IoespR+ic0H1CjMSIR3M2ZA/0hHdYRZ
	 tzpwMfJgvjDo9TPb8Xdfal/Y/EIxHAj+uzQnESsabhLmWo2f0DTXpD2/Aema7cimoQtrg
	 g8auWvOKxM4ulcBWilHrUBede76mU/wsDeWkpLVz1xCm1m6PaRBHbaWfiizwWMC314g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5lvs4FT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B1F606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B1F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5lvs4FT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so7319385e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402280; x=1797007080; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=V5lvs4FTKvvujwEtXAvEa7XQ2lwvkRCFN46FiPqxZZteiGNWTMOseUj1xR1dbEhnzK
         LbW4QPfrRA4SaA8Z4xgT3zd7Izg9acdYl1REDZdw9cn4a2BNgS8/sGy67YEbhId70NxE
         q/WgCcT3rWAszj3IkrpQ4h0Hw7aA1i6kUEhYlvBlR3sys81hq9K9m/oizouEV8aeLeU7
         3hP9kXL5tKsqV4ZVIuYE7Rg8+2vhduW23P8EATHxO7SGmqch9EbXAx4xsj+0oU1Id2fS
         hg8Rc4tcT3Q62tA8MMFlJ7CuywYA7vqqGaSVOUfsPKqLsoIjFY8FFY45XUxd0oqsBOB7
         FU0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402280; x=1797007080;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
        b=IQkeAzkwvt56wMsmq8+TFFpk48vih9EIGV5x9zhNBHsN+mPPuRMjvJ+GyFx4UmSPzO
         ciGytNOBZItNp4A+deoPjLxul3QkDl1pAuR+DoP54lVIgyW+qIHV7ret3gH0CSmEjjDT
         zR3VYkB3mZjr2cFiBAP3nWrOcwRl3BflY2DDgKd48JgNT+HuPhHu26ig8BSUEDoGzAHn
         WTrXTan7vwP906iL2PMllwZAkiYLQwt8ozANqoV+BvOl+W+lBcL6GYr0tQgob1le9Qwx
         MA5/se7Exyjs+AVxtdkdLqz0MxS9cJdVLaf2v8XcdF+VNzBJobARlj6m74opF65NNcj4
         0usw==
X-Forwarded-Encrypted: i=1; AL+hErGaJCBkN7N0BHGxCY0qVcshFzlKAyl5Fjh8gfLDli+xLzpC+OO6ak3hyXBpEmmlkcP2De3/GkgpATNWva8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HeTGHaeWxlrhdpxiMK44QMDCK6PdA9Px3+gQyZmhKGBgMKIOm
	8Uh/6MHafLcgALcUJdB3ILAH6imzhQ+oVucWqzJOcqEeGyOr/+p5Kulg
X-Gm-Gg: AZFdTZcVkGRFLhvuxqjO5HqzAygcfAOhyNTeD/GmS4SHdHIFrLf8WOl+AKKC5d2/aBC
	sZMGHKMNdDNBOM8PMjqgv8h6mlyPZm4z8dHF7k6WTZ/fuwpe4SpvAvl+vEs27dd9IvqLMdrJ0ek
	wz7HT0MDzK+rha5XTSydn6nCq1FAA+n/Ec2rnLNQF3+rhS8oxtTWrSH/DAMsIDl78FfWqp9Yzcb
	8QR8WEHufKO+/VjCrF3qGuH6MHORaADpb4A31MG1LREdy2GDFLeUjD7BPlS8wXf6AG1UvxbqvZ/
	GvRfHvnZellvkjCaFVcxvXvDsZIy0cnAAAfswutCx3rdF7/it7Sj0UXbuAFgq6+sYaE1xrpb0M1
	9WFbr5zFxDgxGZBca/Hy7hbZX9KWi6yhOJE9CKguQa9bdjn+6leffYfh+wugz2w0A9Cdfe0HEWU
	Np89Rg2h/WvYtqouoxIPrL99nUyK2sKGWWJbjBYBsDQqtXeMNVs1vUHsZ+uvLm25lhRB7v01hvX
	jAzJcs/igrN7x+US0AjkIfCFv/cujWJ3MyyBEijwPM0Ueds80hK4fcwPuTkaq7W1iRfB6OfE4Jl
	p9BHVCpl3XUkesns4oA0rqrmULp+kcaZ44nYGuKCXQ6OT+OzeZxr7lAOhqe9TFc=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr56196345e9.0.1796402279980;
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm190394225e9.0.2026.12.04.08.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 6D4C5DC05EC; Fri, 04 Dec 2026 17:37:58 +0100 (CET)
Date: Fri, 4 Dec 2026 17:37:58 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Francis Laniel <laniel_francis@npnm.eu>
Cc: Karol Herbst <kherbst@redhat.com>, Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@redhat.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, 1155040@bugs.debian.org
Subject: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix double
 vbios init checks") down to 6.12.y
Message-ID: <axLsZp9QlnabnNm2@eldamar.lan>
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

Hi Greg, Sasha,

Francis posted this already some days ago in
https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
. In Debian we got for 6.12.y a couple of regression reports, said to
be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks")  commit.

The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
avoid double-running vbios scripts") got backported to v6.12.118,
v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks") is missing.

Can you please queue it as well down to the 6.12.y series please?

Regards,
Salvatore
