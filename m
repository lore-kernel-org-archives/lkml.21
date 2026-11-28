Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890466;
	b=zm8tc3PcVaGzbzxYrz7+iYYY7cnIwB68OOw5bzg1gKSQF5QNhfCR5bRDJJtvD8vNZOD+
	 3JpJHRhzWcI4U9+tNiLqASSAqG5cS07SyXnBz622jVQ8ImmVotBWPc90gQk6mzG0aq2KK
	 VSoah6g2P8z4INRrhgIq0vIG+ik7yrIXZbb8dG5BvhYybd9HbCr0TTY1uvVSxkCrv2fhp
	 yhDo3wM9Xz7b+KekJBG0Lgpn5Tc/1U+0k8FYU6x/X+3yv4XkIEY5QwiKiB6NQEfdS0vzy
	 lYWBCmpi1RH+L1gJ7PQJtRECbZO+pYR/x/C714tdGGjmxI1i+q9/Rxutkkz2dDw15dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
	b=r+fvTrbwh/tnXico6q7ERWnIxCLEWBqfFllBcHuVuYKdPq+RMo/3wDxXqiJJCog+a2wi
	 q/S9z8zo5NvUtuJ52Z5b7pj87xJ+EZBe81k20c/6S2OSlt12fZai+HKgymvmFKyw+PbEK
	 tH9Qws8I7CQUe4twAe1hpPf94JQ/7TvDp0KT9S8Czg8JVOk8oQX6jRVz8gN6e0fMxLls9
	 MImIY6ELecjoA9V7Wfsur96o7XaYriyHb0ygoPEZvWwB/f8n7m0L3ravUTx6UDNrhH90I
	 WMsvukOi0C1v/YfJHyW009KxyIbwkU2QDzBUE90t/qJm4hmQxpJeED8yjjdUtG8QRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p59gn6sn;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA94606A69B
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA94606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p59gn6sn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so79105137b3.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890465; x=1796495265; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=p59gn6snDi4Z+USAirQGRE2djkuu81gHB+S1neXc2ZbGDGV3YZS3wA6wdtQHORvxTH
         Fxf5a02Ejwsem67qW8RClKwLaXfGiJ9Lkb3pdMIYD9U6sADBIPGITtCUyaXV8RU7/uIn
         BGWts8MnCjxhRfuM+vo+jAkzYkaO6uFNZhbHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890465; x=1796495265;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=x/Z90q30H8ZRbRF3cBH4cJkn4n1x3oT4Gds82Cb+kZi6fP7OrB03wKKkOW9NGx5kN+
         oo3G3R9071mgiYFopIKNu4Doj1FHFwVNpswOqE50LpwsExXY1YCQ7va7DuUfB8I77baO
         kjCGlWRO3MTiRjNiyGorCKsowIF7zeELhpStUkTRfRfjylcCsM0OjGaX1/IT3pD6cAtB
         uvAwnw2U2VtXmgqulb7eONSC54FO9V6bVcjh8smBB32BUWtzmBtT2m49aSgresK45zkz
         iYHUc9VBTOcxu+AKXND+yyXOyTYJgq0P6YwM5L/HsydEETywpMtqIogIUf3QwO7lamIu
         XyMQ==
X-Forwarded-Encrypted: i=1; AL+hErF+vuZZmZsZDxVTUOABdmescmvApjPw3RusllCXjLLu6heZFvcG7hTPJI9ZkLGW+SRKmS5ykKxV8pxuChY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CdRUP0I7i8F/sTG7CHvbeuMrViLUwv5Gzxd08NRHnKs/ugnFO
	z4q9lrCxYMEtduvR7k9M8yZc2DtvPsn+7N/cdIHieZO+T19SmDlM1Onlvq087my75BI=
X-Gm-Gg: AZFdTZcQlnX3s64vEmwxB0NR+NP0lb6HVub+EyguDWyXQBLTDumPMdCzRicBO5Cl42w
	LlBdTI2GpJMlf9AXNourU+O3FKFu0laJSmEUuRyEcodSx3bGqMnzLjmTkWTgpIUop7BDumWv7vX
	wgx9+hRsGS/hRhBw9OWOWe7IF3aLlwU4TZzPEldq/uwbErckIhUwWEMdCLKlEzT8v0pdGuFBnQ+
	DzEn6Ka+ZvuepT1LYMRxIPvUO3jz55/CKc8QiAEJAiAs4ep6rxptzCBqOVvrKTn4+9KX1oN1OnM
	FmWnxbDbdm4NTzL0lJq/B7sxOdOOlhN57poofK9MMUnCSAaJuRFUsDz4+5pntvsg78+Ptw8PhdI
	lOE6b0/2HeVnK5g94vu09hjJIZz/r/U9VpR1eXSfvrFlgy+4VGik4ulYEMC1+VNJsmPqC8n/zWZ
	d+Nzep4+1nzMJkt2uqsPfJTgx9O71ad5SKaceSkDo4mr2oRT2Rw6RuG1ID4ueq1tGwuVPw1ftZb
	JbRS8cD5NhLFcO2vm+Me7+nv0kfbgNEyvxy588UBhEUa+pdVxXtdkNXv9VdYkh0wbiHQSvyMcc+
	DvOTvU5HVnUKhJ3fE4IX2lDoISxxXBGemgJ53LoXep/TuUnzj5VADUzBUcZykHwY7PGob7QlNzp
	sj/L1IiYjtNEfDunEnmGGaQRBXU1kYpEUoye/fQGBu2VcBYpiERvH+OaTK4HbjOzN51AlwlbKRI
	hXnEcNvtoFgXsiT4Go6rSnqSQQU1k9L/Fi+MQZbJuuBP4so70+Z/6wKvmoeYsujKEyQM6h//1U4
	decvHDyKbchgP4SOKzwkac=
X-Received: by 2002:a05:690c:f05:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b5204c5124mr96724677b3.65.1795890465281;
        Sat, 28 Nov 2026 10:27:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519488d50.3.2026.11.28.10.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:44 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:42 -0800
Message-ID: <3a8fbe6a8642b038635df1975ec4b77094049d64.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 6/7] liveupdate: Expose the sequence number for consecutive
 live updates
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-misc-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst            | 1 +
 kernel/liveupdate/luo_core.c                          | 8 ++++++++
 3 files changed, 18 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
index 8c3814ee3d37..023961a42b29 100644
--- a/Documentation/ABI/testing/sysfs-class-misc-liveupdate
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/class/misc/liveupdate/incoming/liveupdate_num
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/class/misc/liveupdate/incoming/sessions
 What:		/sys/class/misc/liveupdate/incoming/files
 Date:		Nov 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index 39bbb91d0dd4..61c246371200 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,7 @@ Monitoring
 
 Read ``/sys/class/misc/liveupdate/incoming/`` to monitor incoming
 sessions and file retrievals without opening ``/dev/liveupdate``.
+``liveupdate_num`` gives the LUO sequence number for the current boot.
 See Documentation/ABI/testing/sysfs-class-misc-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index ba174e9aae03..3ca7b3875247 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -441,6 +441,13 @@ static ssize_t state_show(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct device *dev,
+				   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_global.liveupdate_num);
+}
+static DEVICE_ATTR_RO(liveupdate_num);
+
 #define LUO_INCOMING_ATTR_RO(_name)					\
 static ssize_t _name##_show(struct device *dev,				\
 			    struct device_attribute *attr, char *buf)	\
@@ -458,6 +465,7 @@ LUO_INCOMING_ATTR_RO(files_dropped);
 
 static struct attribute *luo_incoming_attrs[] = {
 	&dev_attr_state.attr,
+	&dev_attr_liveupdate_num.attr,
 	&dev_attr_sessions.attr,
 	&dev_attr_files.attr,
 	&dev_attr_files_retrieved.attr,
-- 
2.56.1

