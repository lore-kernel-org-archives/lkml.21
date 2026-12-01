Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113604;
	b=jzpoajjPkx0ia0noHVcAIepFCrqHHnBH8btGjMPAOE7gSUYkHi55+wgULu/ASvvKjOiz
	 2TEG2DJKC1D0D8QGRZnmdNgN23UzP/hRYXRPqxIwWhL0Rvr1XFJry4mGa8OlMfmgtz+w0
	 t4ddvSvzmn567pS0Fq3Hgg5kcs20ZLKHafJA/pXnKLn5IH+NDbrN9X1NiuoEhdsBEAn5P
	 GhWw4ukrHzbcpdjBcvT8EhsHzJt24Bd04PrInjnOmyeNBmWH/jcvnYRUxb/1A+q9zt4YA
	 tGFecx/5YuMpT81UKRWg70J7N4WFfHxJPA8RcFDlHNTcX5cI2EgJH2ag/k9YXivpWDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
	b=EjHxN4Sy6b9JCH4JTh3+dTTNwUIjfEObJ31hv63yvPGTOCVrrApBlcZtXEH6Aw0YVQLM
	 7lILSoFNFJVQMNlWIyOngL0JlteI8xHry904Xs+BlGDNLLuEX3iZFXAagl6gju2u5ntHc
	 jhBqHqmsxESH3J1WtxqNDVU7iUxE7IcYJUUi09ZJDqccuwINXty9Llt2GDV/7dMeQWpdF
	 3OB1Hyw4lOTB7tNPsG20PXVuk/uMS5Ua097H0q9tYIi81Ncdg0zwcVOTRhbET0s2FiTDE
	 LDzaf35MEuWwJfuxHVvfIXuHBQUWoRvCsZFQFODBajq68YRO0LqnpTmDmtEThEzBdfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D15606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so13102329a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:26:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113603; cv=none;
        d=google.com; s=arc-20260327;
        b=WwAk5NWC60OgvXXy2j2bp9oXqcJXOmYbdemRNlVM1xL4wd351BwsWiq4JuK6tc0utW
         7jYE6ViljlSgsl9qIrvCg8zCAXQNSd1StoFLiQ0g637+1Zpqw5UiHzRGZgmoJidKHXWg
         hCdss0wcinZTMOsQZziGE2hOcxdZxHxnzAqe0xnfpHeVUZVY+UdUiYgx9AAekJA5rO2o
         3mgQPjU/Ex5uK7q8rOLUveaSeGhPtXO9OQzigiZe23/LbVhbpPi9l2K/rX4n0YyjzvjC
         u8QnlDXijwN/LJ3pWA9tfnsfmTDMo+YaujZLRM5+CpiH+Zc9EJrOJWsmueIsurvkjT8r
         P3Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        fh=YxJOB2+/W6mdytaSatbZx4Cc4mmSaKE13vWNLx0PfMw=;
        b=mbtA6DYdUtgiMWUJAqQglTA7pK/1++0+N8O0/FbGCgA1ftFhQPfwC50DO2yhjysuUJ
         CUtol0iJJdOK/cTQlImS4NGSAOaAF8LPYRXZ3EonQCruYvldsKf+MeZ2H/fSA56RTl1k
         BsiPGxJVpFkLFYEguaUXYyyVMWiprkGh5te7RsxLOizcrBk8zA4a0gnj+JqQDzG5wQ89
         YokJGfo2nfaHbfj5D41SLpUVULVylz7pFJo/p5GoGOAASM8aMmos7N3FtCdEiKcX42Ea
         5fSQlSb4a3+0vexV6G4J6EV+NI7/3S2UoiHRypiIXw6EVElMU2vuZQYpDTZ/YQwafHAk
         pwzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113603; x=1796718403; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=v4GOUFZ5j+ZUkl456cqtC+Us3oSZ8kXrv+jOzVgtO/tkkJeXV+5gWy6Qyyzv+zSa7P
         J3fJkFMZjS81ubcaMIpY7ofjnxngwxWMdbwmIXht/EkNB8QBOsSHgObLKQ0YtcVs9tns
         KXJXJDECMbdPHT4Vhm7jnUP9BzfiuJF2Vj16j23cBD66hj3CGbMHNKzWWiNRK3dCCpiw
         ynSPpOrQudJCjxEPo/QsBuRiDAfB/2MhYYioTmCoXByYfOc3E7UdHXA6DoqyTLVmXBLl
         LRLt8QTCzbb00wuUKgpxjdfxKh06Ab7MtUiv9njiy+UIW0RkdUe3yLSSN65J2HljU9UM
         ACng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113603; x=1796718403;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=qYTLcjwe2gNYZK3WzDjUyLSgoizKGKqR8XHlF8qujEFh9PdbzqsUXfEhEpRnHt8Czn
         UXOOjKy8DSEH9Dtbc6GKQo8UsgfkveOpI6+krGssQb+h1ShVyxMoHq9Fn/HK5yL3LIXk
         zXmaJ4pqZ1GfVrfZ6TLbrh/GlOK8mA5JQmaI5K7q3y/baK1u7DpVxdxwAGoiSHDS3VST
         dzlIV4b4gdZA2vDD+CphrrluztPv8JYX+YZmQd1iHBvJfJU516j23WWLXibUHtyS/DLM
         wQdVfZeOimU06CU5r2DsxmPNLhXWaYaBGSVsSDuVc0zmjkGnyMqk+4QZdxNjqo/jJuVW
         j+Sw==
X-Forwarded-Encrypted: i=1; AL+hErG5L7pwZfPEPkXiP2uYU3c9795s6Ty5hYxaKpZNCvDsQQjzQRabuXuZJxp93nVU+gpRUVuVZWwwvU9x8+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TM1XE8WxEvCoyftekwekvS0ztDsgyno5Ttiryy+z5HBA+/HCT
	an8E4QZBewlb3Ovy7ZHt3mO4VP1i9k3tZthlWjLVhNYOj9pnMeI/ERrPdxEJDKyhYeDl2RzJVH8
	vvyozpsq+oCNMsDVLeP9D59CzKctM8kY=
X-Gm-Gg: AZFdTZcv2zifxYdw3thp6T6qeaZVXHLVvLE6KvJNeuBYmI8ggoliAYux/nMEA4+fqvZ
	OQ982lyHRj9BIx5qp3lunFOihzaYZvsasMhdHUL2pkbolIbn7W2uZj52nlDi8e/6BXkp9qPV46g
	A6Ar/nRGyyXvNHOs/weIVTiJdToMR7rGUXmCE+xyna4SLvHeCbvFxzWRQEeh6dTgqXRYovvU6yL
	zeEatQdTaKpkFFSM+rQ1vGHOqFRA2wZ92M/IVs8ypEroZDpqgXu1JeoDiiawOquDNShaZ/udG6I
	FkCfzYS3O7rlH9O17WGQiBgwSoOpj2gfx4jvZzBk4ZdHLOTp1hdraxy2mBCDVwU6SUR1mM5BB8t
	ukZpN6luo+VSi+pZRIEL11oizE1A8rb4+wDA6TIDDe7LBgGeL/j0GyiGZ1/sxHn0yzAnOLZcaSp
	85Bb+NCPIgQpL8CR6zwahnTVMts5PyrvyOBhuFozvyL/kdmwbMPUSk2pXC6A==
X-Received: by 2002:a05:6402:400f:b0:6b8:f674:e099 with SMTP id
 4fb4d7f45d1cf-6ba37eb3c34mr24785127a12.34.1796113602665; Tue, 01 Dec 2026
 00:26:42 -0800 (PST)
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:26:40 -0800
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:24:00 -0800
From: Mateo Amado Ares <mateoamadoares@gmail.com>
In-Reply-To: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
References: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 00:26:40 -0800
X-Gm-Features: Aa3M54qscOfS25QA4VzHnCYw8cYEymcagKws0cdULbgIcdbeOIHM3SBrKtvLSaM
Message-ID: <CAKpj6=gDLXqEKAwBXuW2PkXhLCgk+QMA_zNnMz798sbAJ4UGNw@mail.gmail.com>
Subject: Re: [PATCH] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: Caspar Adriani <caspar.adriani@proton.me>
Cc: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Benjamin Chan <Benjamin.Chan@amd.com>, King Li <King.Li@amd.com>, 
	Sultan Alsawaf <sultan@kerneltoast.com>, Mario Limonciello <superm1@kernel.org>, 
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hit this on an HP ZBook Ultra G1a (v7.3.6) during Chrome video calls.
With this patch, STREAMON returns -EINVAL instead of hanging.

Tested-by: Mateo Amado Ares <mateoamadoares@gmail.com>
