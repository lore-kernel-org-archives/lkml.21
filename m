Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622726;
	b=2AiiU64hKY2IwB1FOThLueOyd1MGAiToD3JFzv+oPopU5iwtUn9zSqQCDz4pbo46DR8A
	 AKBoJP5HYQUvRS20Xumu+EhAtH/FtDqc6f7LDP+rV5XnnaooZd0Wlo9FnpEqhdnT0A1po
	 n5IWRY8ZlichQ1eehFvBZne2pB3DVhL+6ocS+w2ivDo9pexgdBiV+6E4r5AqxfTb2Ilr+
	 4Pr3T7ARvPYpIMzUxx5/+VMfw5x2yqfHi0Ctd/ZhsNq2wRFbVm1a8HlUw0OsOZ6qbhKdJ
	 5gHmDGbNnfBf0a/HwsM5felTa6A69j1iEArQQqjPp7Db3LBDPeogW62xIz4iiAshyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=BurmgRi+JCFKr/r2J7pLGPIWB7Ly7vJaOPeoLXpx6tMPLpP8SQDRWaRWdT3DrzZyGDOI
	 VGQmEo4BvhOz+ZJEI1jdMuL/9JS7JQmVu3BwQWDTOrlCHeiZ6M0oxN7+hTWIANaaH4sUp
	 aVPizaZgcAtNHfyjXOR8FdthDpq6lsUqub/hW99v4MQVXe9a9SFJOZCAsLfVd12aoJdVS
	 +Mgq4stVC/Z2XdyLTu9LCTdlGa5gV16sgTwVkUM4Yrl+8zzocFd0TUGYH8KK6HErt1XQ8
	 KYyoVYk8FImjlQ/PVkG+Siu0B8elALmWNJlf+MCTpH+Ggvd6Ox8kfIvPlCuVDhb4J/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLAJ1r31;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A4606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586A4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLAJ1r31;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=TLAJ1r316G7AYcc9vf4QvF/kEEAnbWV7lff076ZBuuKMS6P5Q32e59e4V/TNHLDMMZSm3W
	I/Kyyri0FlE2DgJ7SN9GED88S8qWPH+dOY+3tY7gsr2zu2WUcYsdf6AJsvpukHf7H4DTGx
	CKsho0BnnXNoGAEFAga1QSF12yh+rfE=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-507-0BYD4QJQM4GA92f62tPlmA-1; Wed, 30 Dec 2026 09:25:23 +0000
X-MC-Unique: 0BYD4QJQM4GA92f62tPlmA-1
X-Mimecast-MFC-AGG-ID: 0BYD4QJQM4GA92f62tPlmA_1798622722
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so64662595ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622722; x=1799227522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=Dx6jTvMUDYuDHg8fesbnacBJl0R5wdPoQ4RNyQPCI+JSuXol1PlorBkhdc7sC8Odb8
         665Lxz4F5Fmgf4s7AUHLTwtJDw2GpbDsaP1eGnyXZ+MUr+89zfByAAcwxuklx2NxXMZy
         YUVxIn4YMCuJrYcbya81/SnCCnyFj4V9TO/S4HOebikNLTISb7kAwNu+6Wrwh8DvIcE8
         DbLDlVjNBUCXwaFYfzx3ljsBUz20nYq+3ic2QZlbf4g6Q+46zz/m1rJP4Sa4AJQUipsh
         Eohuq2TNX3gKgGwiCS9MDqCl1fd2gCQCyYBTzyTnC31b8bZpV3NKA7EJSgVS4ddPv9Wu
         omvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622722; x=1799227522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=fEGW/p9JnhkQmzk4ZpwulOMusifCbtVCdx+P5kynGjsanN3ZLgy7HN3ZZBBx+fLul+
         YJjaEoS3tzamv9DRbINGc0ixkbgpKVa0H1/b5LItw24WlEGmFSHkOLkQZG1K5IUJ9arq
         7WUVS7kvxlbhx9vGMNGGpPtPDuZ/EHxHR5T8DuSAw+/gg/E8MWN6JIIBb6ZZTesONpVC
         vGi5xa4u/bqRCb/JfhS5CeYhmhNM7JNuEVwZdUCymGZ4qhcRGuzJSsYlF1rgN/z/nMNU
         si/43Pd0SUVoEG+dAFH12bkwKVEcl39j3S/CViDGFKz7fvzu8GxHCFImHWYTToL46MDG
         2MvQ==
X-Forwarded-Encrypted: i=1; AL+hErHeV2szHl9CgQj1JvMTlkcV4xzCOP0KRJywvFqj44SHvXBfU8mDJfDLYznCY3lHQ54f/MZe1y8bvA/6svk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6iQSNg8VKCw5cKWtnfVzB4tgrSbnGGjdy9zJDsfiqousMVgqy
	+c7wp1KpV+BL9qpJloTHmajHJ+dj6Pz3UBDTu8a0jXy3J5fglLwF8WCBYxDlFYqYUII6Oz3f0r4
	d8oR+ivzJ+f9M+cgcmvebUtOYw0xhHD4eYzu+WNULUGLvXyK04qslsThNiP6YOeuboA==
X-Gm-Gg: AZFdTZcgD/6wUG3ouqX3SpfB2S5NJ3cIoh0K2Qv6nakyRJffFl4O0otvfqEyMQqUuze
	GyVA48mkBGKzqAfcrWs6JGr0p1pr1aWIDKkVqtEen4wttFNoO7oxJkD7QRQkvaDICZf34EuQ2Wu
	SbRICY1+eiovjLQZJ6p00JJ8GrjQSN9rHHvwYed665kXNFzfiQUkXRXXPDtkqDAdLulQVG8JJJN
	fcjX9UpjUwR6qhuZ4SGS+I2RvnqlnRk7o/7rOx2yltYN7eAudbMyuEqNHG5WhU2QjXPlXnqg2Jq
	kTqz2bfM5mgDFBjkwF8qQ9VsPE6EhBaGGxSiJyUZCzqzg1eGo760VfFLdnfsjwTiiQHTSKrAWgU
	8ynD7NyclLCaJ+DoW9JOpEKR/IQq2HYpzM5ZDLoR1R7b1YzfyvWhFZ/3l8gyZRY3hOoEVfhguRg
	CdCLg1fM4zy/DcMkg0pxdaxIZS5W7pWeAIaRBsfJoHYDVgSBYnRyF3Mpo=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211955ad.10.1798622721869;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211685ad.10.1798622721383;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm151489215ad.5.2026.12.30.01.25.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:20 -0800 (PST)
Message-ID: <12d2b189-5b10-4b5d-9c01-acbbab9f5afb@redhat.com>
Date: Wed, 30 Dec 2026 14:55:10 +0530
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
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> LUO already logs the number when it boots after a live update, but our
> collector can't rely on kernel logs from every host. Add it as
> incoming/liveupdate_num, next to the incoming state.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
>  Documentation/userspace-api/liveupdate.rst        | 2 ++
>  kernel/liveupdate/luo_core.c                      | 5 +++++
>  kernel/liveupdate/luo_internal.h                  | 2 ++
>  kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
>  5 files changed, 26 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 26f27c94990b..3d222c49d1f7 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -24,6 +24,15 @@ Description:	read only
>  		the underlying KHO handover.
>  Users:		system monitoring
>  
> +What:		/sys/kernel/liveupdate/incoming/liveupdate_num
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		LUO sequence number passed by the previous kernel. Reads 0
> +		if no LUO state was handed over, 1 after the first live
> +		update in a sequence, and increments with each update.
> +Users:		system monitoring
> +
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
>  What:		/sys/kernel/liveupdate/incoming/files/count
>  Date:		Dec 2026
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index d9d7b5f9a39b..1093406743d5 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -50,6 +50,8 @@ Monitoring
>  
>  ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
>  and file retrievals without opening ``/dev/liveupdate``.
> +``incoming/liveupdate_num`` gives the LUO sequence number for the current
> +boot.
>  See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
>  
>  See Also
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 27289ad969d2..1f526b445453 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
>  }
>  late_initcall(luo_late_startup);
>  
> +u64 luo_liveupdate_num(void)
> +{
> +	return luo_global.liveupdate_num;
> +}
> +
>  /* Public Functions */
>  
>  /**
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index d25ea4be76b9..24e488d0614e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -118,6 +118,8 @@ struct luo_incoming {
>  
>  extern struct luo_incoming luo_incoming;
>  
> +u64 luo_liveupdate_num(void);
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index ab3f0f84b49a..a3adb3a7aa5a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t liveupdate_num_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
> +}
> +static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&liveupdate_num_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

