Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085458;
	b=xNeTviGPILFluJVQ4UfkFEHueklDvOwNd5TH9nRo51LofS72vEsMeWvp+dZ9S4MsxVoB
	 bvxCjE0lto0xa6MZhzxCaTodUDFZ15Xptct5jIZTv7PKEOb9pEboHoNMeCaxiS+xpN7Ty
	 SeUs8DmQlyr0a9AYdorfpWll1k+395ctUJmKLdYiRltc250GjRqAQC2ymvPv+3NEa8kKI
	 viXx8ABQH+mPQM0nFK6W1WXaCRKUrYIQi3tSdyptP154HNIpccDMa602mVOA21cyGdf4T
	 1S4fvEj87uorYGReTTJFMkJ3wTRb39K2RuGpiaYiu8d2MIA2ImiWJsiDiSql5ywhhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=;
	b=s4kZqo2PBHXM+0G54ozLn8ip8wUfOQfYfOKIjkCLPSh9l6jq7ZW/w1zfpLlshWnOFcRt
	 g3WOz2ZvVxrnNSnKFeoqM6vA2/3ANJ3DRcZQqP86LFNZn/fDbNtYIOmkxzWgOcGSTfnd8
	 HJBClhPOdOKf22etn82OAVG4c0ZA9iwrDTWKDQYjg5zTcM0VLc8djc0X9nWug7ka/Q3Gp
	 Uumqo0Yj7Vkg8PIqMKX8OOPeNufe+pUtpPNipuWoIjtJeX9VyZnm9Hy1OdzSkmfvBLTDd
	 2RvTLwKZ7YspYLFRC3JfZGmX0aVVkGKMB1SsBT2oLr0JWLgKDoXdaGoaUOemwi5PgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GQYUjqlx;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD158606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD158606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GQYUjqlx
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so3436517eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085457; x=1798690257; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=;
        b=GQYUjqlxTjhS3oX6w6bJe4MNnZjj32lWARasovQlZGSO0gdFVrDD94nEtoiAYL+ZQ0
         HGOrzdZRKfwFU7vmsE1LbtklnNU1b6qOGxsO9UKd3aeltONK4PfKaL4KUkD6QwQx7sg0
         bRVoxwxIfW4TbfvULibA5JMOStVbp70YbL/gYIo/GpreXPVm1TA5Tmwa2UKXBb35mddb
         5tRlWBQgvGD+yRubEWyrTD6dS83IGtZMTgqc6C+tXrlJ+WowyD3VxX/abSIV9C/RHDDN
         YQvsEopOkukUrjShZVcJwhGDaU2zn+g3kwsVhe/mBt4QJ3rg53/2cn8wU4uUnNFcYzLm
         RnUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085457; x=1798690257;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=;
        b=01TxH69WI1jmlZhUQlknQmrR1WtrpqT9sOcAzTHy4sL8sHHpf4fxh/6sLtFGTcOgpN
         q0vNb86NReujN+xfgUb0RYWFnrSdXy0nqKe0PPuzVDs8Eol3fIDOHfSK+7UdYm2YlipO
         nYFDJaL52Qk76iaidEqPnrxGv9lTrD5WOl6eVV+i9kYEEVs1AYmuWi4V8lxIDtx+Ozvf
         Oy5SupBOQCsR+XqyRNeGw6OJt1SVlrIb9bdNsGVK94MyUtMvpA3apY7dFKd4rf5y3pXi
         HmBcVbR674ps1/swH0pomLfz8+qXa91WoCeuVkalZrMbvb0PokerA4ozWUDeITMrfBTO
         TV8g==
X-Forwarded-Encrypted: i=1; AL+hErFS2Vbheq7EpK/1+XeIzgz76yVb2szfjRUXV0/JXUvkXy8jQnrkO7uE3DmzI4o+hx8UzEDWxjzDug8T0do=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ38Bnrih1M+UibPZflJ2oznJKIMvuXgTLR9cjn6y3dVnl/mMV
	wMpKbwnnY+pbQfexZqBJvwpH9piaJ3wsgzAw2A3VKyz+YxSBtzVhmgSPWqt96v1mI2k=
X-Gm-Gg: AZFdTZcLv8x8Z55y4kk5blXs/5kIe17MuUM5mVC1faPTjJ7AZn/GM+WtNAvTcl0YkUJ
	3rabX7oF+9o72EAQkkDYgDHwa6ZtTv7SREQ7UQevJ2OeeXv5GW/3Ts5XIbJQbVkDcXLx+CgMsp1
	+lWAfrLEzb6KONn83FN/wYUNRygyaOyvyiH62gywjFeC+oE4/vQsjGS/bSeP2CgOOjEZEfM6KVc
	UV0K9FkN+piEN/BqmmlLtDil2HGNR+8ETJdI5AJ9ma7r1TeNWLKFVobUMwhgdyyNY2AAxfEkPRp
	4JX0HU2gskc6YJcx6BoOSdKP5A51k5hGWleoTnyM9ikvT2ZNZFqPtKRA9qJeMXZqw+6cVWAODKI
	FnziRURHXf5sdYoxCk/eUqet0OtOF3owraC6gUYJgVRTJI0dDBJSAgCma8/IGyhQiRCXd4DtLz8
	VnURbUP7ZsFvPTGsCEN/RNrRrFlpjrOru506iiEaPAjaeDuBCV6J3fvmbSDiMfjUc6/n7HR8XEF
	aYYa6O4dgbkTGG+Nt3Em/uvK9DTEMrclsaFFsecfW9LwX0lZsAsCR9jNIN7yr2KN74rJiht4Num
	LqnX1VWZI0pgMd4O36DFCylVNvIeIrv7C+qYbWYG00vpEEb/Ecv/6SfWel0TkYltG0q+ScNsI0B
	RCw==
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr12262060eec.3.1798085456362;
        Wed, 23 Dec 2026 20:10:56 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm12525144eec.23.2026.12.23.20.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:10:55 -0800 (PST)
Date: Wed, 23 Dec 2026 20:10:54 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 17/17] nvme: Add support for CQT to nvme host
Message-ID: <20261224041054.GA2956380-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-18-mkhalfella@purestorage.com>
 <780c512e-52c0-48d5-9fa3-bd39edf440f1@suse.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <780c512e-52c0-48d5-9fa3-bd39edf440f1@suse.de>

On Mon 2026-11-16 08:55:59 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > TP4129 KATO Corrections and Clarifications defined CQT (Command Quiesce
> > Time) which is used along with KATO (Keep Alive Timeout) to set an upper
> > limit for attempting Cross-Controller Recovery. Add ctrl->cqt, read its
> > value from controller identify response, expose it via sysfs, and have
> > nvme_fence_timeout_ms() account for it.
> > 
> > Use CQT to drive time-based recovery in fc, rdma, and tcp transports.
> > Add a fenced_work delayed work to each transport controller. If CCR
> > fails, fencing_work switches to error recovery immediately if CQT is not
> > supported. Otherwise it schedules fenced_work after the remaining fence
> > timeout, which also switches to error recovery when scheduled.
> > 
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   Documentation/ABI/stable/sysfs-nvme | 10 +++++++++
> >   drivers/nvme/host/core.c            |  1 +
> >   drivers/nvme/host/fc.c              | 33 +++++++++++++++++++++++++++--
> >   drivers/nvme/host/nvme.h            |  5 +++--
> >   drivers/nvme/host/rdma.c            | 32 ++++++++++++++++++++++++++--
> >   drivers/nvme/host/sysfs.c           |  2 ++
> >   drivers/nvme/host/tcp.c             | 32 ++++++++++++++++++++++++++--
> >   7 files changed, 107 insertions(+), 8 deletions(-)
> > 
> 
> Might be an idea to make the 'cqt' sysfs attribute R/W; this would
> allow to restore the original behaviour and/or tweak systems which
> do not expose the CQT value.

Thanks, that makes sense. Writing 0 would skip time-based recovery and
give back the old behavior, and a non-zero value would enable it for
targets that do not report CQT.

One detail to sort out is that ctrl->cqt is read from Identify
Controller on every (re)connect, so a value written to sysfs would be
overwritten after the next reset. The override needs to be kept
separately and applied on top of the reported value. I'd rather do that
as a follow-up on top of this series than add it to v8.

> Otherwise:
> 
> Reviewed-by: Hannes Reinecke <hare@kernel.org>

Thanks, added in v8.

> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
