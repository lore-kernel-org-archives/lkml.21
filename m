Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975795;
	b=Y7J/7Q2kXOagX4JfLgeqfuSjyl0vcqaNZkbr4z3DG7KZ5rpsiD8gb1towljKUr4o2GYN
	 Qvn/vMgQ5J7Io2qAxHGZ5vGv+NMPcdWImz2iE7u/dxgdUDYWqblsHAvuiqGJIsFOaSB0V
	 YpFTAequ17XM277FaDyTrBuy4nDVERBpjnKedUgjQC0PoO2Cz5GO/KlSE6fNu/bayVJS/
	 i/M76ve8mONldj0deMYvZRku6MKAJm3DNsAlZWSSVdLE/6BN5YaiHqphUdiM1RTISk4sc
	 GyDF5nTVIWw3OhBx70HVPZeMVJ5LoOE9t5GsR45HT9SNWCUw8fSo2G00apJr9RcuVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
	b=C5xUSIycwNRGKxokGMdOBmND6+tV4JTSfjFWgAjUtLdBcb89exfO69y/iXsNxrFfOR2G
	 DB2h6QME3YD/kOXTopZs3YXk8+TlcEM9dpKDmkQ+uFTAGI3tdP6jnyFZ1rrmwu0WGP1R6
	 /h6wXNpm9CMRyd09ARiPoDAXLGvqINb1U8WASam7c26QNYLRq99TGFxyelEThWQRgjqSL
	 mKmlts4vP3Zm24OUHXv1bWBRkXRcXs4kEQpWcCLC/qJ9CqCpFtutX3B2FM+p5VDwbHt5k
	 pNscTPTumnaZ85DAry6St8j+cMY3pW3uY7557+pqESFSDDgOZs2KKmNk7fGTiRAnTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58756606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58756606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f146d5607aso49165ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975795; x=1797580595; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=WkevFLbwB7XaX2FS2WX04uxdaE39IjVYWi57KJstZ8nkaou/GLatYg0Y72DFBLYeTo
         C4Hu1ZhpHAq6Fw4omsDtVCEMHJAA37JamAv6gZrZmLOFfV2nsd4URobqj8FI/RQYIOjM
         ZqGuo0dY/noyJZZx+DUsQM2oxN5fg23Qz1P761aRDRF1QLQ9RxlPL4L/oQ9GoBwd+q7Z
         enf9tgxxeblSdXz2uteTkzM0XcKSC+QMA5NQWkFeyfMDKyUGF+DbrrVzevl52EBC8+sR
         ozlF11960HY5GWzz2mzjHxBrZuIntFB8GjdjyUkYMOoFggApiiy7BzSVvMxiPpuUJioY
         NDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975795; x=1797580595;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=y2ZImXIPnkes0LYRJ/ve3w/oqrp9drEnb44B7JbafBTl0XYERp9MTHsIQp/RTdM6hr
         tZ4XUAZap/cK7LCj09h3sx7IL/KjCC1rgUa2zeRfgTdIlC9ka6VaLhcUDIslGAZ4Ijh3
         LTyUudQXbC+o1xneAIubdBTBtldp4uRGCdTi6X89NqpUwDtQaPQ4l2JB+1WETW7M2dm+
         9heFcE7iJ1H02CYIPk7rc/2Mh6abrSd+Y+Lph6aUooL8JzV84l3aDVp2nck2Ss65wenS
         QKCxm0YgiZZgL7nZGHfoViinp1iIvZ19eNrC956xWGxQCoWoYrgYPwhVflrUAJh7aBdX
         moJg==
X-Forwarded-Encrypted: i=1; AL+hErFY0Mq4WJvEHlM8X5j7pxda7cyMsfxU9R8Nf3ysvhZ4HtklnUD57e6OLU8NkQR/BodugX8bYzm95j2j0PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaWEcvNJnfjqZEnMcpD9FdTMOeNm4L14YQtGymJrdURVV5l7V3
	uDGLoPWtXJiV9QpAAF+VGdJ8KXB5JI6ZuDsKjXhLJIzslyVV1xZI6E4BizmBVfD3pg==
X-Gm-Gg: AZFdTZdpPd+kAKmsQ/vNd4HB/VRfSqUHEsM6GWBRkLUbdEqpyY9fEfxRYoJWrm653oo
	do1Q70C5d5hc0eYh+nixL7FOG+Z9sGJ7QftsZxnL6TU6bVPdXgLz7SJ4mFbBYa30RL9GN6LvJF6
	dbx3NxpG6LGk1zi+Rr2cBcff+xJjds37PMBqmHSprpKAJCYbdtbc22LbyIdd79xlaygn2TkNQmg
	E6rhYEZZIXBwNwMYm1TAYHDpfCBd9ZphVrvisSBkW7ixeug9YZZjcEiIYemFcXpprE6p/FrT65/
	gpJLRccw187lbUKUaidrvT8biGLVR38llTcHbw7HJUB3gDs5gQ5ZoLBGBofQsNEBCcodrX+ozs/
	uuSpyhnPnr7MtgNIXnbjKegq9MHCDiaZIi7npd0QbEcZFrWzu9yBDGF/SX1VqqwlO25M49OX5Fn
	fGwbF9hGXjUJbFoJz8Jmsq4CaFcvDhb6BXZTuWSa0jpYwubzMgA2S47xDGbhdaxKn+bqLENJ+Am
	s6s6ole7gafpzwGKD3bv1BEtp1khZL0UNwm6u9b9PSRBFPUuttsUDVfDmqNtQWpBzX1vA8n4ujA
	qtLGxTKOSmZDgAEuosx+C8IzPc52A1g776Fa7YXHkFqn9fsnIlaesSc47rGv00XZ6QLDuop/xc3
	Kf7bWKPJkeCJT
X-Received: by 2002:a17:902:eb8a:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f48754ba1dmr425945ad.18.1796975794288;
        Thu, 10 Dec 2026 23:56:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm1652693a91.0.2026.12.10.23.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:56:33 -0800 (PST)
Date: Fri, 11 Dec 2026 07:56:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Danny Gonzalez <digonzal@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <axusqtwAIAqVE2gq@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
 <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>

On Thu, Dec 03, 2026 at 01:14:37PM -0800, Danny Gonzalez wrote:
> On Mon, Nov 30, 2026 at 6:23 AM Pranjal Shrivastava <praan@google.com> wrote:
> >
> > On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
[...]
> >
> > IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> > (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> > SPT/UPT root ports' nonstandard ACS Control that a plain
> > acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> > logic and use it at both places?
> >
> 
> Makes sense, I can work on adding a shared helper that also handles
> the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
> has been merged into mainline yet so I don't think it is possible yet
> for me to update the logic in pci_p2pdma_path_blocks_translation()
> though.
> 
 
It's already queued in pci/next [3], thus we could base v+1 on that and
switch pci_p2pdma_path_blocks_translation() over to the shared helper
in the same series (just call out the dependency in the cover letter).

That said, I don't feel strongly about it. Keeping this patch
self-contained also makes it easier to backport, so adding the helper
here and converting p2pdma in a follow-up once both land works for me
too. Whatever you prefer.

Thanks,
Praan

[1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=next&id=9469bccaa3526dc3896cd59d4f25093fa1ae9a65
