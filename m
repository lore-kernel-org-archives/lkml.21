Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786038;
	b=rNEnR1e59hGc/PQBUDrO5FJgdi1gSM3K2Wa2OhH9ggcxjENY3W/rDYUKifaqLeuUbc2M
	 XNYZroKqECxJW9hWo0WQujKk3StrNmBjLEg/OXolDSBiunedJ4t1pYmFvVhl8CJ+6fq0A
	 ejeGWH2sgtCaGEqv5EwIcAdCqqMHA0dR/RGTsu9KKw4AdP+PCWbV+QmrMDLxZpg0cYO3n
	 TUg23iF4Js5X3FDsYFP+OpwK5uqx67F+WozAwi3VBNEXgUKQVlnH8XJgD6Rlhf2fTH4K+
	 aRXFIJKIR6cy4sH8a+i82pT+YWy0xEDjc/kN3u0/pKKFzSK3NQklyPzEFq4MORDb/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786038;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoIndm6KIBUN4zYi+45bHkI+qMOhHMYFbX29F0rkMEw=;
	b=BokwhHtkJcr/9fKS+CJn/r90Fis9g+qJL3hPCxGWVzn+J/DLDM2pmQtxclsDNtpbxzWX
	 pyeFewYNuOzOpL7MgzjGzSOvbuTz2n4WfkMeVeodc2bIJF9WHoNvlRv+ENX0hwBq0eJ1c
	 JNEb7+Twt8sGVf64HKRdbvBrCb68EUAXNldzMjHDK+PtyGzVqtfrF+L7qzE9nFRIxIPG7
	 pLVzHIlzVSrPF6LlLDwdzPcYQXkk+mnZiIY/NLnNA+Yr9Qwsc0RDyOkiMrL12KsQPtwR9
	 uGaLsXNDAna8QgE7NsPPEk8ge7fVPdSDMG1TJMkvJ78S1zL6NQdxtnygZDyT2cj72qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZINMO82T;
	arc=none smtp.remote-ip=95.215.58.248
Received: from out-248.mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43778606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43778606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZINMO82T
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nxzVmBlEkxMn0FCi6yq2fJlYN3ClUPkflbh623MC3OA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786035; v=1; x=1799390835;
 b=ZINMO82TFaa2X6vHka8r2lAkdRViDS+TQgznoVOcCiYkDVhNzff+ujl90hZIvosQTYasx1Ls
 ZbDfrHV2GZ2qaDtLHt9SoVNOR4vnE7MYN2z7ElYyrZIkWmYAzR/63NrcMBO8+ooHehk6CPU1sdR
 If0sG4NX98/xQkfcxprlSjuc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75b9b7905dede837;
	Fri, 01 Jan 2027 06:47:15 +0000
X-Mizu-Trace-ID: 75b9b7905dede837
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: dell-wmi-sysman: fix deadlock on module unload
Date: Fri,  1 Jan 2027 11:46:57 +0500
Message-ID: <20270101064658.62772-2-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101064658.62772-1-muhammad.bilal@linux.dev>
References: <20270101064658.62772-1-muhammad.bilal@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

release_attributes_data() removes the sysfs files with wmi_priv.mutex
held. current_value, new_password and reset_bios writes take the same
mutex, so rmmod deadlocks against a pending write.

Drop the lock. The files are gone before their data is freed.

Tested in QEMU with lockdep, with an SSDT providing the WMI methods.
Not tested on real hardware.

Fixes: e8a60aa7404b ("platform/x86: Introduce support for Systems Management Driver over WMI for Dell Systems")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 drivers/platform/x86/dell/dell-wmi-sysman/sysman.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c b/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
index 0a5410bd9ad8..11b92888a1a2 100644
--- a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
+++ b/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
@@ -327,7 +327,6 @@ static void destroy_attribute_objs(struct kset *kset)
  */
 static void release_attributes_data(void)
 {
-	mutex_lock(&wmi_priv.mutex);
 	exit_enum_attributes();
 	exit_int_attributes();
 	exit_str_attributes();
@@ -344,7 +343,6 @@ static void release_attributes_data(void)
 		kset_unregister(wmi_priv.main_dir_kset);
 		wmi_priv.main_dir_kset = NULL;
 	}
-	mutex_unlock(&wmi_priv.mutex);
 }
 
 /**
-- 
2.98.0

