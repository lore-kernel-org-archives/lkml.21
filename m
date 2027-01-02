Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867243;
	b=5WJP3Fq8+s+kmEJ6yuwlqo0jyrVnKnjtTIodALw20DP90vz6k1SLFrU+mBZETulm8l1W
	 YfrWB4ib/UfWSlcGVrJP2YeZWEThdLY53nRNJZWI7Hp+bpTGG2/N0geTmk/Zi7i2lciZs
	 NNzpFLEupORzb/pFy4qfLxZ023SRISDzrCqxnMUfmrMAomIQuF+H4bNM3+8ODinmEncuA
	 T4ThiFNONodD3wnm3prkpxCkTrIHpEshvbEWVxHplAnYaUtFctHEs03o6JR6qAVq7GuHK
	 Cch5og3Wiaf6R+HSVZUSEn6hoPF87eOrIBnmur6GdFn7EpGyLF9TIXVVhuGe+duY++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
	b=gmcvptSSW2Z9600Sbmkhkpm7sV4isX1dzMARx4AaHNyrA3B7tSPZvqrzq5/4hZBZ71kI
	 +oRIMLxTT7ARnR9NfIOUEZlpcEhgCP8QE9mb52JxMLsIu7kCPdkwIfCh9cvnV+7e6wanh
	 QzcYT0MlQTYkJcURZc8aWzSPQR7RyEn7EGioIVR87E/qd8OUH47a1URPqnWz0bwUoB0HI
	 f1dudC21PYAxaRxTjSIUMM0DXLnYaZ+o7qHV1+AMrHEIf7wHaURtbIGOYVbiHBKNIToQd
	 zMM3oUuVH4/zz7q2qSvkMAsdftTBf2vL/j7Jg8gAoSOpT73EukwVmvKxAinnZUMl1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5393F606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 05:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5393F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6718379f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 21:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798867241; x=1799472041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=OnnhxxU3tA+B+WhQCc5ozZ5IhXdlCR49JVVRkldKyS8NSj6N8GElgFY0DpYJ5cPVT6
         WvLchgvM14GT4H47rTeljDjugR/lFZhXOO+5O2VIx2vT3Wo4AuHmgEvuaCLfKl0m6Sk2
         FOmuiwTmKoV+xPUSsz8a/UxwMUvBqYge6/QGsEIEROXkNxbo7lt1zQNHl+1VsC0n875G
         Nt5r3BPX5B2Gw5Im5qa1PF3XIwPD2SU3Hcx8BjVX3hz5Uh+KLKQNaaF/ApwImBoK8aFt
         AWL+8ntcvOkyM1sRzYx53jWgni+aG+ZYdaqEdeLMfTP/9lD3QZUMDsRu6lGb7r845F5Z
         NiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867241; x=1799472041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=Tw/DXtxpTlhUqoietg/UCjtveGUkA0l0Ya7UsAZhJBAndQiZF+AsmKsDCqF0xanGwI
         0biHE5Yjc2Lxv/iCNS219M5gVa7vPV5+G2ry+v/PcG1qePLV1kEOr1atays0hphADysj
         FrkGvmoXscP6A1CjIuQ4NnMFgz+/dNw/QoyAzPZatpds86xifLHTW+dupwJXWEi2Hn2a
         ibonWQ+Bfgt4Q0+BfkWBl0koLJdKA+URc56+5M+nYQXqscLVgbdqzBCYSDlrh/juPXMl
         9l4mPh6DdBm/HhBQjHetN8Pttv3P2uQCjObPdftMLLpka5eGqWrVw0k5vrbFp6yozAn/
         LUAA==
X-Forwarded-Encrypted: i=1; AL+hErEfD6AHSKS2BCNLiwVJV+eau6hfuRjGooaO59LfKYtmffhzu8H/uwlW6fC3dYlgTgozN/KJMV7DSjUA8CQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+D6SQesEKYAfQgL3GG5bTFenu8+iYBHVHNUir9uYepvI+OwCF
	CfM3OvDe55rKqlzDabhFQo1rNYPXv5IGhd0i9UnXhFNcJWl37m/suh6T8X6v2EAVvPB3SPCR2/h
	tleHyrrU=
X-Gm-Gg: AZFdTZerJTAR4ecR45q/JttQsvn7VcgrIiTES0b42U3poEArfOFayAOwNN+l/bsLsha
	ugcVlA9SUrGVag0EVKddq9XBWLBKjBXQmHYEAFrNY9dTppcuT9NZWthrtDGrV1mvMfzhDiElma0
	aT4r4gcrNCgFAgK3ozm11JfvfzYoKMXYw8hnfHoxnuPmXtgK+3UxQJumKNR82884MHNedwJUigi
	LmQyfgWXvzAPGOfpiSMLtdauyidOa9zT4feOFFx/nfrNJt5x314+FT7PnJYj8VbARQztMhiMrk0
	4MSYExCekrbQDGGSCeR93Z7auWApmlrL5MA4svEhs1otgzFjhrWf7UNLL+GlJPbjBQR+Qhw5idI
	xYDAUQVUyr+sFfkWQ7+rjoksKTVkaSw51JIh2vbTroPvBt42GurjivT0OoBfs/518vG6STHeV96
	LiwsfLKJgG6jI65KDGZryfvXPPFES6MpRDLjr1iZ5+VPSotqsol2F/4nWBYMqOpkKFu0qWDse6K
	T3cefpoW4kubjNgcnP5FoboKBk2Bp4hLsJmW5JbZACGILYBxb94H2AH5DVViC5jZs48LRNFxb/x
	pSkRaKze+zXfbLCarUI5WB/tAWMsvggG7zkzus9X/5HJTxOSJoyyDrzOuwV5CvZbxgPrHJAV7Vw
	8cnVn
X-Received: by 2002:a05:6000:420e:b0:4f1:5673:9c13 with SMTP id ffacd0b85a97d-4f16c2ca792mr27660098f8f.17.1798867240824;
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm77910294f8f.27.2027.01.01.21.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Message-ID: <1baadfe2-56a8-48aa-98f0-2eda052d4e1d@clyso.com>
Date: Sat, 2 Jan 2027 06:20:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 13/30] libceph: keep the migration watermarks of
 redirected requests
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Jan 01, 2027 at 06:19:40PM +0000, Alex Ainscow wrote:
 > +		if (req->r_tid != tid &&
 > +		    ((mw && hoid_compare_wm(&hoid, mw->wm) < 0) ||
 > +		     hoid_compare_wm(&hoid, wm) >= 0))
 > +			continue;
 > +
 > +		dout("%s req %p tid %llu resend\n", __func__, req, req->r_tid);
 > +		if (req->r_tid == tid)
 > +			req->r_t.ask_pool = 0;	/* the source's answer */
 > +		cancel_map_check(req);
 > +		unlink_request(osd, req);
 > +		insert_request(resend, req);

Hi Alex,

There is one more case in which a write that the source has applied is
applied again in the target: the connection to the OSD is lost in the
middle of a migration, with no new osdmap.  ->ask_pool is only set for a
new osdmap, so nothing marks the write here.

After the reconnect the client resends its requests in tid order.  If
the first one is a read of an object that has migrated, the source
redirects it, and this loop moves every other request below the new
watermark to the target, also a write that was resent to the source just
before and whose answer is still on its way.  The target doesn't know a
DELETE that the source applied before the object was copied, so it
applies it again.

I tested it with debug code in libceph that drops the replies of one
read and one DELETE (a blkdiscard of a whole object of an rbd image) and
holds new osdmaps back from the client.  The migration is stopped half
way, past both objects, another client writes the deleted object again,
and then the connection is killed with "ss -K":

   send tid 93 ..0b read pool 7 osd0 e67 attempt 1 ask 0
   send tid 114 ..02 delete pool 7 osd0 e67 attempt 1 ask 0
   reply tid 93 ..0b result -2 attempt 1 redirect 1
   send tid 93 ..0b read pool 8 osd2 e67 attempt 2 ask 0
   send tid 114 ..02 delete pool 8 osd2 e67 attempt 2 ask 0
   reply tid 114 ..02 result 0 attempt 2

Pool 7 is the source, 8 the target.  The object that the other client
wrote is gone, in 3 of 3 runs.  v3 has the same problem, 3 of 3 runs
too; I missed it there.

Having such a write ask the source first fixes it, 4 of 4 runs:

@@ collect_migrated_requests()
  		if (req->r_tid == tid)
  			req->r_t.ask_pool = 0;	/* the source's answer */
+		else if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
+			 !req->r_linger && req->r_attempts > 1 &&
+			 !req->r_t.ask_pool) {
+			/* resent in this epoch: it may have been applied */
+			req->r_t.ask_pool = pgid->pool;
+			req->r_osdc->asks_source = true;
+		}

@@ handle_migration_redirect()
  		erase_request(&resend, req);
+		/* not ahead of an earlier write that asks the source */
+		if (req->r_tid != tid && !req->r_linger)
+			follow_earlier_write(osdc, &req->r_t);
  		__submit_request(req, true);

The DELETE then goes to the source again, which answers it as a
duplicate:

   send tid 114 ..05 delete pool 10 osd3 e84 attempt 2 ask 10
   reply tid 114 ..05 result 0 attempt 2

With that change I also ran the cases in which the reply of a DELETE is
lost and the client gets new osdmaps (7 of 7 pass), fio with crc32c
verification on a krbd image while its EC 2+1 data pool keeps migrating,
fio on EC 2+1 and 4+2 pools, O_DIRECT reads against full-stripe writes,
and CephFS with and without sparseread: no bad data and no KASAN report.


Thanks,
Xiubo
