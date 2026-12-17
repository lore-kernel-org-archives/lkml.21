Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482599;
	b=We6zg/OKlAtbcpkbJFHaagVFKR6PLYa5esyyjecMEel7E/kh5Bez3Rf2Kqke7LxaWv9l
	 BRNsUwpMep8fpGUtAkqTcPEmh0kUPWiy6r7YDxz47AG9c8bj+jz4TdceSBlPaYVErYJnG
	 sgDR+9pc5qhavTUTgI1JUc32Pxr+UjmKYE2W7W7ekmmu5nAJ6p8fINyZX/FGOzGFdrNTW
	 fMjjdQV1H/KSbtvh7I/G57B6ASf27UX44p8/0bHhVAIS5L9/s9VhQpOCRpUjPOh0gT7EH
	 A6/OKrL0GAfhF1eEC1qkhMZ/oo2GM3090mmz2rxVEo8D4b2yFIMhe7Ss8m1KhujbHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
	b=tS9yCGiFqdhgis2C8IGaVI+zwnh1Q/BXP+UPII/OCbVvSplKF3vr/buCzR9zcPMPYUjQ
	 z2Ux0B0M5jcurnw4QbinCM/8Har4IqktCb6G7lVyTGVQyFR2WQHMttGdqc6YEyXBkcsNf
	 lcXtvHr4ODKWCopZnWtNeBBeP3V7KHtNUIIdzhNZkgdfFx1JyTfSMFBmrP4t4gML7nHPG
	 5s4FDqOzerv7aDJ4h8J1XekhSlkcumWhKIjwAprgXkhN6iQjz35ZmBu+bTE9zVq2F3WLG
	 Y0wSoYgcX+JSxLFYSw2r6FazxdKamt059bfn2O2ngoWKLJltzfPWriSFMIcnw1v7Tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jd9ENO/i";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HFnD3c1k;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BBE606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BBE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jd9ENO/i;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HFnD3c1k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482598;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
	b=Jd9ENO/iXO3ELiafbUYEvKb71trMMXsOT0/PgpcQovnZai92P3qqfC1wy3fFDl+LZfMHAI
	HH1GeUbjFNrsWwvydKp93ijdQSpmsiCYMMfcEh9sUZY0BErqS5ZsqDPvz6zvS51tSoo6FO
	54fFbI+4GJT+JPrylj9maOkvr6cDops=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-298-XJXMSYiIPFmRDdj65LoM_g-1; Thu, 17 Dec 2026 04:43:16 +0000
X-MC-Unique: XJXMSYiIPFmRDdj65LoM_g-1
X-Mimecast-MFC-AGG-ID: XJXMSYiIPFmRDdj65LoM_g_1797482595
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c387718754so111076e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482595; x=1798087395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
        b=HFnD3c1kbL5b8VbamC4g6YAS7aaLJHbKTP5KBmj3gK6J4fwdq82BqUduhrXKru1g+6
         DStS4myK7lUhj1khmmFYa2m7f4TJ4DBqtogUq36bS6+ibyrN6HSt+Iad0yF2kthhefhD
         TAkDv+uoTHm9a8w7+KmbZGpNW8+knWSLR7+TxiQoHAPKWMkWOnQKu1/G7Hw5WbcbgFT8
         i5A3adCcQkLfmxwiUZ074r3Ii7jzoI7lOiy07k9Mu7xQP8P4ioviisWUXz/XYAeMIPv4
         zg7SPo4WnfxC3MDob9e5J5aDoVAtyBWWviEgh9txpyp4J1v5VEcUV9pkO6LzdUJqeG3o
         0I5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482595; x=1798087395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
        b=yKGHF6kniF4Z/GW/EBIHEK6FGgAB71XlRuOe0kNZTEaD+L/IpK1+YYqxQsvoxsb4a/
         SbdrUmvoHeqNDyBneeNkFO2n1J2FC6ZjiHpC0n1En6cfMFGTF+zAmaHlD0DmoFi27wHp
         2VPPd+r93BkNbZlTppFKf78jRr4fR3QWtLGicqy736UktjEkyWbuHRIwNwl8JteyVflC
         W5PO6tUDqFqfWt4NLhs1n/g2zdngrIGCRRw7kToCGat4JD4VbLuenjZw/GrhQ2+sotKp
         uoCWGQxxkIsKPMQsVyXUlvZt718k33wsdk2imBrMTmLBJTVXZ4AdKbMZGY2smto0hcRg
         yTZQ==
X-Forwarded-Encrypted: i=1; AL+hErE6sYCCTPCsNjeldkRHu8EJGxrxgx01y0mIF7K0esq+WEFX/RhEdk7vJuc3NsdsDigqU4SHGRj1qzoWIYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhcIMCKlBhLMqsy/Z/l6XryQwDYRR/llva8fFuM8NxXwSUJljG
	MUwCuPwIrw+ESdqaVjFTHNFFkajGm1rOQ0g/+i8aTe0N+2I9pVCC1WD1ADRviRJ/W2gzvQFepxw
	3PYpkw23c3/XCEIZJEq6DqjfaVYTJEqOB20KTrijQnzCBHMRhb0jYRG8b9bsk2yY4
X-Gm-Gg: AZFdTZfQB7+kal4RKd77Au7E2Qeqq9PzHuT/yclUnURSLpQR5gfUfGPfXFPh+Cs8wtl
	u8scFJcfKDyuxClGZfpfmWC7MzxEJl8GR7hi/6TmctDgn8swW4y+Yl9uYKTn/qYBfFWbxVrFsrC
	Oj33odmSe4GJmeG2aOSVu80qjFheJ4LiicDZTMEx32XxY+HU6ibE/OEdk5fKH+r6lJIO5vsNxcT
	SHWxhfALDmvolr3hqsH6mVJ2Zw1o8QM6EXBARjRNCEOLrgqvlaY8cZIhWjhKF1v7AD+IUQulKqK
	R6eZI3wUNCd68vTDaJRPvmAFXkgg3X+ae7GYSYxF7VRpBYAHtWqS8WIB85RyvsXKsCrMZuvYouh
	qY7I/BhZubRWa4+2xuehe1PavhWCf81/scpwSKycOahfxS131jbH+Zur2giPo4riQzUJgS2velS
	t1Ht0z
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c55af1f37dmr188706e87.61.1797482595127;
        Wed, 16 Dec 2026 20:43:15 -0800 (PST)
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c55af1f37dmr188684e87.61.1797482594615;
        Wed, 16 Dec 2026 20:43:14 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:13 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 12/19] selftests/mm: hmm-tests: read through a second mirror after fault back
Date: Thu, 17 Dec 2026 06:42:01 +0200
Message-ID: <20261217044208.3464597-13-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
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

From: Mika Penttilä <mpenttil@redhat.com>

Migrate pages to device memory through the fixture's mirror, read them
through a second open of the device, fault them back from the CPU and
change them, then read again through the second mirror. It has to
fault the pages again and see the new data, not keep the backing pages
of the device memory that was freed.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 tools/testing/selftests/mm/hmm-tests.c | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index e5f273ca84c1..6f2b1950376e 100644
--- a/tools/testing/selftests/mm/hmm-tests.c
+++ b/tools/testing/selftests/mm/hmm-tests.c
@@ -937,6 +937,65 @@ TEST_F(hmm, migrate)
 	hmm_buffer_free(buffer);
 }
 
+/*
+ * A second open of the device is a second mirror. After reading device
+ * private pages migrated by the first one, it must not keep their backing
+ * pages once the CPU faults the pages back: it has to fault them again.
+ */
+TEST_F(hmm, migrate_second_fd)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	int *ptr;
+	int fd2;
+	int ret;
+
+	if (hmm_is_coherent_type(variant->device_number))
+		SKIP(return, "CPU accesses don't migrate device coherent pages back");
+
+	npages = 4;
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	/* Migrate to device memory through the first mirror. */
+	ret = hmm_migrate_sys_to_dev(self->fd, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Read the device private pages through a second mirror. */
+	fd2 = hmm_open(variant->device_number);
+	ASSERT_GE(fd2, 0);
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* Fault the pages back to system memory and change them. */
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = -i;
+
+	/* The second mirror must fault again and see the new data. */
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	ASSERT_EQ(buffer->faults, 1);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], -i);
+
+	ASSERT_EQ(close(fd2), 0);
+	hmm_buffer_free(buffer);
+}
+
 /*
  * Migrate private file memory to device private memory.
  */
-- 
2.55.0

