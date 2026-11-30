Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058420;
	b=NB/dLO+zDTGG3LyOP9ISce/ZpavR5yEQz+s5uwZ5i4xK2rnx8su6BoCyimEuyRu2AQ7K
	 K/7pXNt5Y4e/9/Cd6wE/kdZmSOCfIBx3OJDY1xbCDw5X9JXc+LMvzPONrbBOkkP2tlvxO
	 hmUgawoxqam7GDQspcNoSv61D+sbt+gfiIymFga0NljDkmf92WZ8bEYlG9dPEzM57tpRH
	 2kigA2xrxeJM+rQrtudLpildL69OVFDgKTnHZAjGAag0xhMES5AFAJ9Zo6iT9QU/VO+BK
	 wiVphNKR8mbXM/QfUlbqzKk5W2G3KcEXVHy7hdC4CUHy3trXjblyiukj6Q7tl44qI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9XVs00YtsDL/xvvtyx1d6WholkyrmET09ZkT5eewHQQ=;
	b=Ow2Kb0I9h0rL/CY9Fzxn7sbd0By/o1CULa+2IHiktrAl8gr53bMFYaUTwzpLNSyB8BxO
	 oUfJxKOjI/bdl2Lg2ivN0ijZGVGOaqayShER9jW96dOvLXXffduOYJto5WgcbItugylKY
	 X2nRpGoLbiWH+aWuzFWqmycMQG6IiI6WURD/jzakgH+uYjwan7nAREOxm86lHIwqWOX68
	 FwmWkNsdVWTTTJlP1lf5C2c65gWy9YQq98caA5/98W5XmeoHjPqcUuHHv9bPpG/IBOB3E
	 vxLkKHVvmS6WQMRo7N924gKBj4swOeD1JPxg6QlzLXSJ3Vk5fRwk0mXd0Xc2NmCZqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTbY1Y1f;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D796C606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D796C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTbY1Y1f
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so3675208eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058419; x=1796663219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XVs00YtsDL/xvvtyx1d6WholkyrmET09ZkT5eewHQQ=;
        b=LTbY1Y1fqOuH/Kyo/K6HUZq7Ldekcaw+i7SjND9G29qtv5qEf01gEqi2P/Grj0s1Qr
         8mbXWijGGCpyhn5aJW4Khud30D2MA0czV3gPNNXa5EpgnDbQGEQGPD7r72o4yoqgx3B4
         5R89lIAVNUSX/vh18g6NMPTrAzpN3Fp4gVajduzkj+MYE/MTiife9rcF4zhHMMjeQwmL
         jqie+e8bdQCa7WvW/hkzC9lYEtE7w6cPtYwcKcNQEYIgXXsV6MzbnsTaeAu2pr1DLzaZ
         VTrZ9Wed4/vl4rGT5fHUH3q9XXMHe5gk6SVokEHeWmrxc10VEkfdJPVchhA4Wkjzx7LG
         0SDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058419; x=1796663219;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XVs00YtsDL/xvvtyx1d6WholkyrmET09ZkT5eewHQQ=;
        b=WdXl0VNcOz5Hgitm9WzEiu+O8+zYv0zsP79pQ2SEssg997u+rF23/HugL5paA+V4Oa
         iBTdUpGj76qhTwQa/oR78zc0eyxazZF/4NRwIIu0r7sjtrYw1+u1pUHrgyOkktIL+9t1
         MNOZaar+4jfvtGpPKnDJgXCwtL5L2Z4PQjRv5vRuDDv3oJqF88RF0+sb92NjzWr4PVzV
         c/Z5OyBImh0zR9qanQkfsbd7PmuXf9k4vtnSU4qxHLPkZ479FxkM3J8K2V43It9cX9Fq
         klgsJikhN1QekzC6XtcWykADph9llWUPcLfPDBNih/pr6hW8kwiE4dSPrUwGV4p9UfXd
         ot/Q==
X-Forwarded-Encrypted: i=1; AL+hErF5MMmFCKwKQtN6L9GF7dAdXlawTaAHq80x/GLDO4i/TLlHTzdgfk+A4hovEZy4HPhixZGw7H+IFfcDkXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z89ajCqGAXVFzs3GBZqRl0zPQGHCBqlD+mE0KEjpP9i4/KxQuZD
	QW3tlhb6rqXkDuiGO2Bqmv2F/NUEUywPrtupejScbAl2Ph8tqT5BVb++5v73S09JSQRgBA==
X-Gm-Gg: AZFdTZch/iZkYaq8RO+2ccL3ghzBNriX5VNX2V77RcStryoo1Jzw4cRa+SrUNqsWoM3
	QqKznlY7rHa2vbT6C17ara7uxMFLW4KCWI1YG1e1M/3fbWRZMfegaEmx+7hd2moSoz1g57JzPxd
	TsfsPT6f+dp6E8rU+le4lpHUHcNy3IlzCqdSricFlMuh8Lhiv4od2MT0dKQhVSw6VdzsFpKXz6O
	nGZGOVLY+HaB1D/mep10+J3NS48KwlXba8MK3aPKO3v5rTK5JDIU7UAZxNoncLZ5YYvP9LXN4W9
	J4hVvLFHhQdoTDdrKzM1v52MLPA7ub37PL7wtXlQX15tvYr/KcCYIv/ZhUEq4haemjxBpAcI66m
	S+2DN+38jEtk9FaYE1W85fMmZ4PoYgZdNp9CV4NEeSYpLSZSf1BZ39dt1AhQKLi9IKo4HljzLla
	LZiHfdmkLZg3yvVXq935hzFGgPokmE9mFz+iyGOcb5fpwmpKXmFBPNZmx9ruuv8f0wwr1GZ9p9R
	mmugSaPfvjfttMJDNjfiaN4AewRS5Nmp3UCj6sKrRKbcPL8P/1/8nSIL4LAX1KKnLuulj2TYlSq
	kPdLLseTfY7c9j8KTFwCnGRQjS0mHSLCTNuCUbC2cAsYKpu0Hn1byciVQ5FS2cMinHN9KAFMtlT
	RWegBcHZYqgCodC9f698=
X-Received: by 2002:a05:6820:3407:10b0:71a:f1f3:559c with SMTP id 006d021491bc7-71b395bbc8dmr18091484eaf.82.1796058418649;
        Mon, 30 Nov 2026 09:06:58 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380c6815sm22789430eaf.12.2026.11.30.09.06.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:06:57 -0800 (PST)
Message-ID: <961d2251-8fcb-4421-ba5a-214338d19bf8@gmail.com>
Date: Mon, 30 Nov 2026 11:06:56 -0600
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
To: lewis@retsim.com
Cc: alessio.belle@imgtec.com, dri-devel@lists.freedesktop.org,
 imagination@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 luigi.santivetti@imgtec.com, ryanbrue.dev@gmail.com
References: <010101a211d069dd-d7d74cfe-9be6-48c0-a9ac-df04d73fa3ed-000000@us-west-2.amazonses.com>
Subject: Re: [PATCH 0/2] drm/imagination: fix teardown use-after-free after
 removal
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <010101a211d069dd-d7d74cfe-9be6-48c0-a9ac-df04d73fa3ed-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Lewis,

On Wed, 25 Nov 2026 08:26:44 +0000, Lewis Lakerink wrote:
 > Overlap with pending work:
 > Ryan Brue's unmerged system-suspend series ("[PATCH v3 0/4]
 > drm/imagination: fix system suspend, and the callback design underneath
 > it") also moves pvr_watchdog_fini() and drm_dev_unplug() (guarded by
 > !pvr_dev->lost) earlier in pvr_remove() (patches 2/4 and 3/4).

Thanks for this! I hit the postclose case on the same SoC (MT8173, 
GX6250) a couple of days ago. After the device was lost and then unbound 
and rebound while KWin still had the file open, closing it oopsed in 
pvr_vm_unmap_obj(), via postclose -> pvr_destroy_vm_contexts_for_file() 
-> pvr_vm_context_put() -> pvr_fw_object_destroy() -> 
pvr_meta_vm_unmap(). That kernel already had my v4 applied, which 
unplugs first in pvr_remove(), so unplugging earlier is not enough on 
its own - the drm_dev_enter() guard in postclose is the part that covers it.

I've now run your two patches on that board (v7.4-rc4 plus the board 
patches, lockdep on, and a local debug hook that marks the device lost 
from the watchdog). With glmark2 and KWin holding the device open, I 
unbound and rebound the GPU, then closed both:

- without your series, the close oopses in pvr_vm_unmap_obj() as above.
   with a device loss first, it crashes earlier, when pvr_remove() calls
   drm_dev_unplug() a second time;
- with your series, neither crashes, in both cases, and the GPU works
   after the rebind.

pvr_remove() still warns about objects that are alive at teardown 
(pvr_drv.c:1529, pvr_fw.c:1023, drm_mm_takedown(), pvr_context.c:549), 
as before. I don't think your series claims to change that.

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com>

On the overlap: v4 is not posted yet. It and your series conflict in 
pvr_remove() whichever goes first, as you expected. I'm happy to rebase 
v4 onto yours if the maintainers would rather take yours first.

Best regards,
Ryan Brue

