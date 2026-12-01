Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141933;
	b=21LUp64CEVSY7AuF6yQ4QekC5pegM65EcSpWBNuCI3lyrUQncUapz0xrmCnQ2sTCHHeb
	 sPz8R6hervNGDfHWuPQzDQYcLzJvuLGFMEdmE1H9Cd81i1KL5i7t+nhZG/ejolsULX2Mw
	 0Mp4lt58ykfJ/gltAKZU7aIpt1lqBjjTSBoy1cGlflIgPZ064jU612vzWGZuZP06PXSr9
	 Sxj0kzyXw5lXM6+gWs9NEN8WVg50GkLYryo6JJ/YtFv8b7Q6d/fFwlSEGAO0nfDCnQxEv
	 IwxtT2EamAZLPfgKzQKu1Zn03WmZf+VUhCvoczZ5qPsmy0F2ziOQE2d5+vrn/gNbwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
	b=1I3zPhzR8EETwj+vNxGJ9pU4VQy+R+EL1JmZRfBL82hpVP/ggnDo24rcRt7g2MSzEUFN
	 3DoGzyw4h5hv1r/IJqYtsuXeTr1Aj2bxj0Si8iw5nU1rlwjcoZ/ZPIJKGMIE1EOH8gRtB
	 r/xxRFpQ8QEgx2rgrahm2SoN5NdmZwQhlwLCT39KuRA4G16AdFyxbML1+CDpfwSv4RqG3
	 /X1tm00JcZbz7B0eRDrIAxE+2w855P7lo4bFmPcE6GaE3emKOvmbVmaGGpjDyMoRXrpNm
	 hd8JOM9pCe/gKBIlctSpHaUut/6fRHK6QpAZSMDZ30Qyi01n0HApXPcdB4+VEZtTFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A40606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A40606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso11273947eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141932; x=1796746732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=QQ7gi2K1dNNC2VbSMgcHKcHkIDsmNsSNpMkjTbr+ObO8a4Z846UuTCJMoIzN/wBUrL
         cxv71K6gD+pMommx0Y8j6MgxxD0cqaHNAyrNcaZ9judOetZ9Ev/QLMyMbgBYxQBP1Fsy
         2VGtsnsmR3a9N0b2aX0ayVvK4fPpy3SFUM/USJ+Knh7bd0V7ZmG0Z0EgXDZhlMJ7i+NO
         oECR01kZp1sKthMOJYop+CoQsvFK/vI/I2zBNaEmSXNBHGsb/6+j3ssx9R4OHuai6RGD
         eJRWL6rClygK1w2vsRP9Xw1LUXotjhtORcz5YVMdPedB3C2N+bgrTRcW8ZaAZfm3V7gT
         lYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141932; x=1796746732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=hwpiuVfDRzQ7jNsZtd6DWylCfjueerL870n3fr7mtoJZpWA1YUYjI8C4L/LHjHw2g6
         HllhIKUI3tB7whiDeeMLsTrGtcmP4n26rIm+bjXE6bjhqJqlm63V2vn2W6ijA9Pxu6DJ
         jY6Ksu8DWSWDDSZB+6kaJc9wnujDNVTMCLFrh8WuC1VLkBeXoHm+UM6Xf1ag4NGDhhL6
         uphq2ycf5zWRFHz7jWwvOzxhLvLPLDZE1XjDaPUOQP6N7QbOKvKPDIkJnQn89sllrM9X
         KcwXxmRBFwbQtjxUsLIx4/4OOWcMLuMQ3SuZOcf2zVGIPqmBde8Fqv4oJZsmEvwHNO9J
         ezZQ==
X-Forwarded-Encrypted: i=1; AL+hErEGYjakpv9aPgKiX9kI+yjp2qWWdJADgBqE7D70hS1DuJzQnpIVc7OltD671N2jSAhuV3J7znsvFHDTjqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f1zHjDXwYtFHkYPbbFXzPSSKdfRAVheK0l0G7mUt1lDy6tIpy
	rmuewJ1/ggF89G69RaXE63HPNxORmh66oG4C65X5oeQpeGld7w2gbHxSQmFUg6APOdk=
X-Gm-Gg: AZFdTZdkGwWG7T6CKsF5x+9YksztwaKgJGsJ1YflouRFUZO8nDwn+u3AYU1lGBhHWh5
	cwesBK7MDh3rn+SNtHZ673lTbd4EQadVgApUOOZrdHNJIB0KMY7pmZ1UvhqdHSclBeDZHzWotOk
	deKVxEvnQbQLsk/gExCC7U48TANj8m7zcaXdl5jsOcjv0D+k3PQMoQxqQuBOpItf7aSMkw+5YWG
	DxmTVZyzkM3oUNc8ILaS/l/0/3LAoMEbLh1H9bPV/ExRh/xNalyvrwk4UwcVgwUheJi+PTITNN7
	cpOnjpLN1eRivs8UDuXqpYZAheSMwiRg3ShByxp5CAZaerDhGAYag8hQK+mgVWDixdSlak7xIKK
	egR0TmePReoRgbUVetmrBTuGM7uVabaIDNkt3FgzgraXhjGtFHWTxcQSN4VuiLY/rLw8S43fA89
	/a8+boHccDaijwwrjjk/Psa5EkJ1yZKe3N3/stLe/Pn5ikoGF22Bkm+7fLBpToKbXWoqGj9hMb2
	Wr94wl1ETURX8Q2QAp24/t7awdayhR89FgY4T5SiewxrEOKqujdQIBnILT/5Hj/g+EZpIWKHJgH
	ISV02iXmdMH2Ks4WqkqpCAr8tj+tXMEpdl+yAauI3IoRxLtTl/V5o9ulXqPKucVuRCyseUetMQw
	TYUOecjM=
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr22476924eec.0.1796141931553;
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 02/17] srcu: Let GP completion take a size-state snapshot
Date: Wed,  2 Dec 2026 00:18:00 +0800
Message-ID: <20261201161815.1637481-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc163..16b1a6b677e1 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0

