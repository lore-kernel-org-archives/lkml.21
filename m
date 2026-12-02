Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213216;
	b=bO6UyQ1ZC9Vu1Etgf+E0hd88COkodKkffC16qERoeVlWALjgx7acvP11am6aW0pt7pmt
	 ntsO2L1Z/0d+qLChCatXSQoQLEcmpoXOcFVmtT1+ztiFHc93bDg/h340RLTg+aK87/0Ix
	 KfJPu5mlPJwQw3bTBJAAsadTXVf1bhc1qrtUGKk+NMOTd+wEtigxXz1P5jXEHTl9ZAVN6
	 qSWVtDqTBTnVhc+PGMm83iDZKoebjMjBn1z4/vaRYn12ZXIWcfdeaRLpDOaLEy0OkgcER
	 QQUAkqMChPV5swT743oBmcMkUR5nrT+aQ3sb0WNGgJWk6n/sNz5LR6A/e+kZMqlWoyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213216;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
	b=SyaXhAjZSTJdeXXJJwomUJrWteriOW8LTsK2bMJ8ubmyvQe37wnaUlkjiqcJk9ZTzy7C
	 HqOTtqI3MgfXX96vPEEf7tKP2GZ5fIk/MvLd8RnhXfY+H10zBV4+4WMxrZX2bEMEmUyFt
	 qf9+vaBR4QFaf6nftDYPG5FrlJ5YFjyTLjR+5yOusEEJyPd5nl6CKaFqojDI0uHSuWv4D
	 aJUel2LYyKlH33h0eZ1xnbqja7H0pOwpFFgguo0Ggt0/KqgAARkbXbQIo3mbRxpf8NKV9
	 /ByKVyikEMV9N5OxCmv0h85V8kjC0Znnn8zO9MPOg6YLv5rZ67M4XGaGUcXBegNS2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cg0g7Iia;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hanvm8ES;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BC9606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cg0g7Iia;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hanvm8ES
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796213216;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
	b=cg0g7IiaUzudw+t07tIsnyh1ok+AdNqHtHoDY965KkOedeB1fl1lL3G1V9+ciI2hGEO4pv
	K5uniyUdG5+W3aDSsNDmy6vut2yNQPg4Y6cNMZa9NWuz63IFbkAS4Mjn18qYGv8NjLUeHe
	mfnfWYZ+JPfsiCalWwkvHMpK1zLpFLw=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-fws9_r3xP4CE0G2lxxHu4Q-1; Wed, 2 Dec 2026 12:06:53 +0000
X-MC-Unique: fws9_r3xP4CE0G2lxxHu4Q-1
X-Mimecast-MFC-AGG-ID: fws9_r3xP4CE0G2lxxHu4Q_1796213213
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55daa76673aso185494851cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796213213; x=1796818013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
        b=hanvm8ES6kGo7OgGV6Cq+x3uwYzZxikpTnqwhK1qo4DZcBn7IPyOHN9TroVR4Hd0Fu
         yJfQdMP0+Tt7zUtbBdDc5fFZkqzpwqt9wZvUb2Exg3gtQQSUy3sh3MAWnqNT7R9NtIsi
         vl679rWsFTc4L1mgm1Yw+dD3WJVVPzqM/8GQxZsoK+fFIHtSTJcS5ZyEBbdok/ITRV4B
         L2xKfIg43DlPEHnDJKaosdRwejKnf5vr8pucFLKFmuqknPb53WVoWXBBnjw4xvnrul0+
         o5f9IBz9Bogcdj65XA+1J3i9YYLxRw66gxWxDahT2V1GeFSMsb/ff0T3ER+7/GASq/Zp
         tqJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213213; x=1796818013;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQg8P6M+1Ns5pg8gHQ8BUz0UsRavw+1ltXtTQ0T2Dvc=;
        b=wwuXHaSJKNEejMksKSBCuHoggMoMwsrUnEhNpak466F9oss8Tmn+MpfVp1XseekwT7
         suqDtTai3UYozVC3DBW/li1Us0U+aV1XVn4q72k2Bd4D2Cpz0W/ZdMlyDf/Qtkpipezx
         A5K68lKxe0eHFSOUHjx3tAPBLtQuVNNHbunTxNo/8qMS4aPUhPLAwplKIsZRQJotttQO
         rojBSVP/OZgcjruHSzJUIcw+sE1mQH+4rfWaek1rNaNwi/4QWcBakJ4VLcDacShFe3FK
         +P4HldcWPyR9f04a3+zKDFpcjM2NbEIM7Uk+++Ve+YGX0HP4f7S00/KdKp3N7OWJVAxo
         cinA==
X-Forwarded-Encrypted: i=1; AL+hErF+jOGJwfyn62iaJcmLGkOkhKNPoSly7EG/OXDuhQxYWro+f58lsPcvMMeB/HerzmavlhwhUzCj5iVmzAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XlMbDuPtDRZwGOAsadvCrdER1xa+rxDeL7MPtkGvHKLw+17Lu
	aDvm33nWG1Cbq0G+f9M5Vygg9/sI/sYLk5Q5Dt0f9AKInSKDUl7f5XW2NGTewHvidCTGux+k0fa
	cxQoRWTBWx3m9Q67mcQAkZK7euWgCaoBXGT25IdYv2ms696VvsZWbBT+ahHOpf+YG6DpbhTvDWo
	bo
X-Gm-Gg: AZFdTZfs5fV+2IFBsY32HjUMuw6pGNcIx05xVHBetXPZd0Ptb0CQNfgI3F2kDKHFGwa
	//xCoCgOGw9hiCFH1Tyveta1ySfl4PjRCEW7jySehdKCqLVX5ulPnKEhFcnCS/v3pwBdpvtDvIJ
	dzjhW0CkmyTaruNU6OvwnN/Oi/+352kbkwVDs1O/LvZZy43bSfz2eAiVXPvfZqL8O+iGeCSjoZh
	b0V84kgbKeM0WTQJKSzwvhQo9iMHBcgbMx3sUEE6Wm4Lg/sQg8aT/c8hQKzEybIx2gjId0CBuQ4
	udwjKfyFXaLPMzxdl67uqu+VHSXaiIXBQ161E53D74TSmCY5uQKY8rspKpm+QqonrK0RR9jY219
	gbHORSO76S/pnzWU4QCTA4dtlW/dcVZB2SqxHOVpO9e8+gzEz4AQZ0Y7jYfzSQZ5h8uCjwiDFxS
	6u3PZIPhoOkB1JrdsQ2FyPzj3liC5iyxtONcxIToLrztiNEN0+6Urq5SpP4zDsXTbk9RZ7ANhGe
	JcKQM0WjtQXjqK1BLlXYK+09M/FMnC3VSIRaLuOCDSduyThcAeQ
X-Received: by 2002:a05:622a:4d8f:b0:534:20b8:5d1b with SMTP id d75a77b69052e-55d76a209abmr701729481cf.38.1796213212562;
        Wed, 02 Dec 2026 04:06:52 -0800 (PST)
X-Received: by 2002:a05:622a:4d8f:b0:534:20b8:5d1b with SMTP id d75a77b69052e-55d76a209abmr701729091cf.38.1796213212160;
        Wed, 02 Dec 2026 04:06:52 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm335488311cf.9.2026.12.02.04.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:06:51 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] libceph: don't assume the primary leads the acting set for replica reads
Date: Wed,  2 Dec 2026 12:06:49 +0000
Message-Id: <20261202120649.543621-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-b4-libceph-replica-read-v1-1-6c4436b238ca@clyso.com>
References: <20261201-b4-libceph-replica-read-v1-1-6c4436b238ca@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
