Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962639;
	b=j/AAxAnaTW6c/gqF3nVKhVh2EvvDW9LhMOcWjedtykxYiU6QChew3iC2s3wykOWDgpvl
	 POPm9dxjxqJw/eNqkzB00FwDMStouDzyxZPB1GcZMddZ/Y7zji5NvRaMIwTP7pvNXJEL+
	 mIvNEnI5aU2JikFX3iBfyXWXPVyIOPsj2K0PR20whFB2Sigf8whZMpWtCFB3p1L1K5Apk
	 nT5cbcaWbpO8lp39ua4V2mif9Kc/ivx7C0e3d/aDc8uDD2kOEO0wEWgp7P5mGgw+dKI+S
	 wyBstowaGb+Tqo+tklccNYrMwojH9Iro4M1GxC1iqsObSDx+cs6p64rrH+A1m9EsnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
	b=WfxRUlsk0PM/YN8nnrpQsQXIIISof3rpHw5CUI3SV0QT6cUvP4LqpvRnA01jUqH62qlA
	 FHhn0Cr1sk6mNlLGeD0AxIKE6vrkEARMx2zt91lwhyuaZ1Hl36RT2fE/NhzmupaQOKvtf
	 SmwYiuqRYPTfviXyACukDMQQgVowUShh7HSpRpAHY7eJMJ5f1rCL9HN18o0EbzoWyxLcC
	 kiWNTLKfhsztTk9qF+tSS8SB2JcsWFtaeMOqVaQ7kwgVafEgiFcPL/WCfrsT2MkBaeP/C
	 ZqEX7nEVmSEwrPVxyxqF2WWeu4uswGT3PyXhaJZomLL8yOy5tuZVKUi/0jlC6oJjEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLcgJUB+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7CD60A260E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7CD60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLcgJUB+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so1363355eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962638; x=1798567438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
        b=QLcgJUB+RnrX+1lcMVf212SkCugWxW7LRqm6ZBXG+PoelB8dIguIp2KcZPzWFKq+3S
         IGzrokXCyfGynERM33SelxQe3mesmM9p8OT9XEtuttKR5inbgQC7KjBBDmIuruSbiPdG
         I/+ROhF23x8RjVBL+u/oQy9337EXeA3TxDjGH5N0HHCfpEs5kAfqOaHKNHMczXsBEgYX
         NiyS0j4SK23iC5a4+yjYHY9ad8zI5RG1mfrFC/53FWXRyY+A7Ew6IuKzelRaqV5HQSpX
         LzNBlY9WbnRY/m+C25qy6zGveuPe8ipoQhCPtMC2mh/gMKXxs9ia5HioPNKMvZnhzc9y
         JF7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962638; x=1798567438;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMvRkp/u15thqNsJBWP7LccrfIOOZvshsedhUFEm3VU=;
        b=ydF2e/oUcwoPvTR6as4WiXzgo21MrfwY7bU7qkogjbu/gs6XgcFs8bcXprU6YKYf0Q
         syZh4z9epyBvr8eKBdn/es9Ww4OISQjlHZXGqCobVNIH7nm5AxAikkfqWToW63H+Lpv8
         0+1bj/jk4epXKsQ0K1HiE6wWTmO9uxbD/Y2dl4P6x6DCRdhvNM7+ibcMCLDNdA29NE5H
         R9VTJynGejPRhF4pSudi4/sfMCQlGOq/0sYPJhzPpNpIIWupAmki7phEQ6Qzznk1zf7P
         Kwp3IvzDot7GtW9UbgVNbARnPIu6v139QVz9wJ4fW/e5F0QkZUKvST/SRpypTZBzgwIy
         9dNw==
X-Forwarded-Encrypted: i=1; AL+hErETp/vw8CG8qB21Nb1/nRz2ljBIhngAa82fEqdmZsjaVcmGQ4gJ3MWOv5mrD7FhnqeDgp0OfpEUJbzOPWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWk55nLd7up9bAfbG7AYwGhG4BtkmR2A9eXk17JHoqj5gxNu3U
	j1gHMiVmiUY1uG+Xu11rV9cIOk0bpwnnrqQn+ETK3i0ISwNP+Sllzogu
X-Gm-Gg: AZFdTZfLrLRJMKDSsZ9ES3YPNIMpFiIdHIbUkVJNeGPzk4iBBtAitOoAAeEOtrAgPaT
	HNrhN2l06b7/KYcOtnEeYy/UFv52QBg8CSRNHW0vuWs+p29TEi3cF72g6TyyZyh+QwMQcEeGeP9
	CL8PvuESFQANbTW/sEt5VhBE8FnnskdUxhRTRYKdOjaF1JWzA0mTV2anr7YD0IqiH95bzCLxDw2
	2diUgrYSbkR4yb/bPuISISpziUwYcMQhWH0/SaDQa4lMmPGTDl+Vlsckphu+WuIPU+y4t3DrrA5
	2HoDsrffUVuCwwM2NJBuKnlPe94UtS+armlHvDadW2qBryAQZLjQ3G2JGj8m3G79zRKldHZoHF5
	0FihCD49wkxOsQz/HFW/sx0Uoxo6iYMbBF7/OTUJg2dEb3q81zHUAntdHGTNHJM+BUYIO7j2P53
	hUm9aE0+gsQqQJ0c3rs3LCmcDdRQdgbsPqiXsaUgD1YEDg9HE6kz61LTwOHsyLARds/WLjmu7gN
	WHv0Fp3sO8hfoYdt2uGIvj1wC8FAgvznmFfZzRA1S6AJ26FurNYstGNuIE9CVCIjsyjfCluiR69
	7XGQd1/Gtbs9PWrxGWZ6YZQgCLbAgBb/syB3qssEfsGVaIosB47Qu8IkiiIlgTVOZBhZ0P0gkOB
	pSeHT0JHV
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id 5a478bee46e88-38b279310f1mr3863801eec.9.1797962638202;
        Tue, 22 Dec 2026 10:03:58 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm36768342eec.19.2026.12.22.10.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:57 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 5/6] perf unwind: Find separate debug info without loading symbols
Date: Tue, 22 Dec 2026 18:03:50 +0000
Message-ID: <29d066e8-31a7-4e29-a6ad-3dc98713e3f0@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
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
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Libdw currently relies on symbol loading to identify a separate
debug file. If a library's unwind tables live only in such a file,
skipping symbol loading can stop the unwind at that library and
cause build-id marking to miss binaries higher up the callchain.

Use perf's existing debug info search when symbol loading has not
already found a file. This lets libdw keep unwinding through split
debug files when the caller only needs mappings, not function names.

The search can retry a missing path under the recorded process's root.
If that path names a pipe, opening it to inspect the file can block
waiting for a writer while perf holds the DSO lock. That risk already
exists for callers of the lookup; using it from libdw brings it into
the unwind path used by build-id marking. Reject non-regular files
after resolving the fallback path, before trying to open them.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/dso.c          |  4 ++++
 tools/perf/util/unwind-libdw.c | 21 ++++++++++++++++-----
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index bf0e96c23cac..9103edb2e206 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -624,6 +624,10 @@ char *dso__get_filename(struct dso *dso, const char *root_dir, bool *decomp,
 
 		free(name);
 		name = new_name;
+
+		/* Opening a FIFO could hang perf with the DSO lock held. */
+		if (!is_regular_file(name))
+			goto out;
 	}
 
 	if (dso__needs_decompress(dso)) {
diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libdw.c
index d49901b1571e..f9328dbf9da0 100644
--- a/tools/perf/util/unwind-libdw.c
+++ b/tools/perf/util/unwind-libdw.c
@@ -42,13 +42,24 @@ static int __find_debuginfo(Dwfl_Module *mod __maybe_unused, void **userdata,
 			    const char *file_name, const char *debuglink_file __maybe_unused,
 			    GElf_Word debuglink_crc __maybe_unused, char **debuginfo_file_name)
 {
-	const struct dso *dso = *userdata;
+	struct dso *dso = *userdata;
+	const char *debuginfo;
+	char *path = NULL;
+	bool decomp = false;
 
 	assert(dso);
-	mutex_lock(dso__lock((struct dso *)dso));
-	if (dso__symsrc_filename(dso) && strcmp(file_name, dso__symsrc_filename(dso)))
-		*debuginfo_file_name = strdup(dso__symsrc_filename(dso));
-	mutex_unlock(dso__lock((struct dso *)dso));
+	mutex_lock(dso__lock(dso));
+	debuginfo = dso__symsrc_filename(dso);
+	/* Unwind tables may be needed before symbol loading picks a file. */
+	if (!debuginfo) {
+		dso__find_dbginfo_type(dso);
+		path = dso__get_filename(dso, "", &decomp, dso__dbginfo_type(dso));
+		debuginfo = path;
+	}
+	if (debuginfo && strcmp(file_name, debuginfo))
+		*debuginfo_file_name = strdup(debuginfo);
+	dso__put_filename(dso, path, decomp);
+	mutex_unlock(dso__lock(dso));
 	return -1;
 }
 
-- 
2.53.1-Meta

