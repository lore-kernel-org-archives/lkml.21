Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945992;
	b=oUxRhMF7YKAeWYbLhtkProYqAsJRLjmaZGeAhfMki30e1+/4W3PQzFgtpmoYueyKTpxA
	 ox1f6Vw3Y4mVUlO23crQYi/Lh56tZcYpilqFQP7s0qHb6obJvmE3Hl7Dib01Qgc/kwS57
	 uSX1euUl675NPU3iSN09WjacJrG7DXqh+y/1srh3O6fvXb4bqj/hEyzu0FAWoM39pyKsW
	 INSP1dZVYDNnD1O+ibvwv5db+767M56DA9cBzbn9yHqN60M56w+M2YDSlssdyXAMo2h4S
	 dtW57Qnby3rXPuDD9BoIqtflCyOBrTm5ENcg9fiQGV8iZapqawPl9SzXNDyJ72RKndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
	b=fNfjElTHUarX7WyUyrCuISVsJgEsZlU6Cfh3jPsndjSBQRU0UOWy66i0ChuTNdjTTmRd
	 5jBeLk4yQ6Gk52Euqf1b0JJyJ6xo6WiQAY74uWN7gOSDoaq/rPbpAUw6pRXrP2eE9O/NK
	 gjKo5CiJyxosRfabqcb+uEg1h/zRna53TozsQfsU8R+g9nSqAGEdIytL3x/AO8RM6Vkn9
	 E/lsYjaEJwlw/iEWxirXzlnOBSA5RYakR/BekrC3yAnriq5rnpD/MF2w3HOSWp+8wKvqx
	 yJzg+UXFUTyZltRWCCE2TKRja51iRTb0uIZGxo2RLRaJutP6CsqBee6ZZjNS/NGd4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OERFulyK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DaNaPiSf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413BE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OERFulyK;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DaNaPiSf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797945991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
	b=OERFulyK2YfKPTQb6r2LAcQqzubhEL2uwifdAXmllxiM8leRnabStm+4hgwBg0QjdH2cQ5
	E/6E8QCtNvOUgWP3yhDArYLpHGC48/Oj47DFZZff1qbTT8P20hMDmeympmxBzQwMovIGl/
	yFnxEXbfEQcPIdJg3FSTjf0x3YrCYWw=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-376-dNjQ18SLPFWTEV41j14TUQ-1; Tue, 22 Dec 2026 13:26:29 +0000
X-MC-Unique: dNjQ18SLPFWTEV41j14TUQ-1
X-Mimecast-MFC-AGG-ID: dNjQ18SLPFWTEV41j14TUQ_1797945989
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9247a0375b4so9302256d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797945989; x=1798550789; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
        b=DaNaPiSfPGDlY/1RY2NXF58N9m5CTFsFCePJNVZ3IG4ZcF2N3JtXDiDuvxsQI8murT
         xX+tchTN6d0J+GFJoKDW07k0nBzaGcz1AJElIIr3G9j42SvcNSPJuRINJvu0jqpkrPNA
         uEdPQBR1QPqQmRetcHYCMjvKlVs0F0e8DUbXv/e1rYvlX4dNcP2x1NuGMeRWDCipWJV9
         8/yPkdKQcxtDn8CdVNY1Gi0z+k0EQzd67bV3+8mEi3ingriJU4ZGu29pgRpLdMoUAhAY
         EOmlo7vn4d3lGgEnBMWnaLzECH4+i9waEgsOLyNW4Vu2dCaVkzozCOpQntA/GJe+BCNr
         Wiqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945989; x=1798550789;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
        b=Cq2hW53K29Dfi+V0Hl1YuzvpiAU7+K16Hs7a4OJ8mW5LDYgrwwrDlCfT93aBz1E451
         7CXg0A8DtviuRGYvO46ttFknx62/j+OWP0rwE5yGh7CUTTGaHTFsyOc3WX+El4fDTP6w
         aPV0ebL6VvNlzyARrtfz1hJPhENjDtJTCnL0YdI8eDXe1le42vXLnKxFKJfHV9cEcBOR
         AHYs1MiHMQPmaKXSxeGvUtJLz5xZDJKplOpym6UqpwXskwGYTUXYUXrjohHzr2F3OZpi
         XOkjd0z0b2+0IFBImxYej/wURdnF+QGQopc+SUP0fnB6spms4pc0cwZx7dTKMBgPY5xG
         pjwg==
X-Forwarded-Encrypted: i=1; AL+hErEupvHQQMX9uYYSY4oUQpcqRrUosdz15BJOVq0GP8wUwGwzYXEYTK7zjNNnO6cRmHsgnftv7HAe6Hba9fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU9oi5l/Os5tGY4OF6j8r5YBdFonVppecgFxaIAN3AtQcyk2BK
	t94Y2oHIteNVulX/LeAEerpQ/XtaFuNl30nr9YQrMV09iJ5wkQ9bTcp0VoAPsARLgm/y3LgPqmf
	2KiKtN3v5MCuV5pPQf+j5oddN+JWrqoJIOhIh1KYzUL/DEjvimmCuJPsx9pXy2/WtDg==
X-Gm-Gg: AZFdTZfvn3ww2o6m63L2RPoc6+vCE3BphosVMcFo+hOAspwhZzEGXzIyqh1LS40EWyR
	tEo0fPg9FlQ+Z9qHejcrKbQyN6+EU/9QNQ8DiJYan95CcRAG1qgaQ9y31Qvy5IWzCrRM/86ziT1
	lqv/RfnIhg5dtfqFrF5cCR/ZFbVI4RCzdAmKNmePMpydO4qqz3aQuxpw66GsAXYe52ve0WcNMvU
	0Iv5jSwfcugk/Vcd3kDUwN7Lok2DjLS0GZTbJxqItoZffIIDnqneUgGpojhNh9tDO8bJlOq6e7p
	R2J+W8dxRUcchH5jxwr4TMWu/QC4QDGBv3gmUUP8pnbJn2Wjb+oT+Q1P+nBMqOstafYhvoYyaot
	S1fafX9eyW9QdXacVSoJQ8hVBw9UlUAXQg1bcilKwJk3kma4INivrc32vRSlkS8QWNI9pKr1jZI
	78oC2YnEgZOVFw/tsVN4JWzHffktOoXD8T+fGth+jb4wBGkZ6Q5g/CZVYAF93ky3GcOI4XF3a0T
	cAyOajb8w==
X-Received: by 2002:a05:622a:54f:b0:560:84b7:983b with SMTP id d75a77b69052e-5608f48d07emr32022511cf.49.1797945988247;
        Tue, 22 Dec 2026 05:26:28 -0800 (PST)
X-Received: by 2002:a05:622a:54f:b0:560:84b7:983b with SMTP id d75a77b69052e-5608f48d07emr32021791cf.49.1797945987230;
        Tue, 22 Dec 2026 05:26:27 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm70647771cf.15.2026.12.22.05.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:26:25 -0800 (PST)
Message-ID: <f1a75fd59227354a5e1142d88f93af9c36b6f365.camel@redhat.com>
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal
 races with hotplug
From: Laurence Oberman <loberman@redhat.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Sathya Prakash <sathya.prakash@broadcom.com>, Sreekanth Reddy	
 <sreekanth.reddy@broadcom.com>, Suganath Prabu Subramani	
 <suganath-prabu.subramani@broadcom.com>, Ranjan Kumar	
 <ranjan.kumar@broadcom.com>, "James E . J . Bottomley"	
 <James.Bottomley@HansenPartnership.com>, "Martin K . Petersen"
 <mkp@kernel.org>, 	MPT-FusionLinux.pdl@broadcom.com,
 linux-scsi@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 08:26:25 -0500
In-Reply-To: <20261222050019.12262-1-zhujia.zj@bytedance.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
	 <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
	 <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
	 <20261222050019.12262-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 13:00 +0800, Jia Zhu wrote:
> On Mon, 2026-12-21 at 10:45 -0500, Laurence Oberman wrote:
> > Hi Jia,
> >=20
> > Following up on my earlier mail.
> >=20
> > I tested your patch with only the pci_dev and module references,
> > passing pdev to the kthread, and the device_is_registered() check.
> > The watchdog and remove_host changes were left out. The diff I used
> > is below.
>=20
> Hi Laurence,
>=20
> Thanks a lot for reproducing this!
>=20
> Agreed on dropping the watchdog and remove_host changes. It looks
> like
> you might have forgotten to paste the diff here, so I went ahead and
> sent out v2 based on your description, along with your Tested-by tag.
> Please let me know if anything differs from what you had in mind.
>=20
> Best regards,
> Jia

Replied in other thread
Looks good
