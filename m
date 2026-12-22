Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962605;
	b=QiFhKXJlOq+JrGZ4tfrcaT3KW89VEbsleuoEN0oxfxE/MYsOcrlxIC+OGP154r+5OaX/
	 BpDgjS3sP9l2YePooit8ZLQkQ4GbQH4Yys4rKtWgY5uTzU4tWQb86GC8IKQGL75b79yJu
	 8O0qxM2wRFe647Yy6MCiww7d7aySYxZttaeYxJ4E8+b220LNC9Ll67qyDwGXhW39olI89
	 dhG17Wwu8nKgnE+7a450jSUZV6ZJNmoseDltKjGtFxqHYwIZupV4mkw0KHBy4/LSPRWs0
	 BIqCvToS4PscN/0QcXNDUEC6Q/BjXyLQwOQQnH7dC1fMFCa5zIzBPNN3o2jzcmeeZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
	b=G6wZzZp15NRhpvk6awWP5GA4/fQXna8/qigyVBBbJ0ItCYJzU1vgryFeV1b6/YEXqwq/
	 ZlsBcNrgi0DcFIPEACvfF+fumUZ8Rd+QoukobKm9GZ7iF4qmdEcAMh+IDCllv7fG4kRbA
	 whFMJ2Cl5r9bZRhFFOACJvaST0/Sgh4LCChGeGzNsc0u/eW1qjYq5v/vMXJyEsRGq9Obl
	 V03IO3gAwdV25dG9PNFfOi1ljo54dvEqfY/0DJWT21E+8DYuX8vrjNxD13XsnQPj+L7el
	 45AhDnGkU8W91XgMMzwsjsnklLMQHk4i2+2OqJg01sYNxgRSizu2NEP94kJDcCS3Msw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lj15FMSS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614C4606A6A4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614C4606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lj15FMSS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso1347260eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962604; x=1798567404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
        b=lj15FMSSXN5d8Csvy5Kn6pdh2z9LsBxe0IClhvoeY55HPTmomIRTGZWYGKW9xTxJz2
         NoH77YEopj6BAaBjCyeQOIQOAANS2q2R/l7/hf+PzhoYCMV0+fI8ITaPAxKk9L5gMjM4
         HoPxoCvwL7v76e+rB3MxKnpFcfuqpQoaviWFn8LSx8EDMaMwWqiPrccSsazTcVAB1+QE
         gSuaGAN+od+1vYFto13qV4SDBvKMKfnsaMM+cWdEJKsldPiOFJ+TYmkqtZ9aYQZv12Yw
         RSg0Dd0NLyfvkWW5NeKACQiksFrURKNB4wtfkt3uEehzf2/HE/6/pLVoLFd/9NwSKZ2n
         iMLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962604; x=1798567404;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
        b=tCmNHsZWx7PTuPcast1EMelibyQwBkep+5OF7hLzg3O5b6u5oFlI0oZO0nCD1WSFJp
         NP8saWjRCVfOFX0jyWymZSnxpW6ReWxm69QsQ6o0cHFzhuCtvf+/UjqHj+7/h5RMj8SW
         3H/1j90QHbYn2d8wxlDOE9VuQeKF77J/6vXChhL0vbvibmn1JD5FWJckyI2v4sYOstuJ
         IL70NmGTiKKpWlWwka+UbcKXmEf9Le7gdmY0DQh6/Wr/vh4HblqHmfjtA/SAt17wNoaN
         S8EgDr40mRQwTH4t4VOLm4taVSj6funMaQdeNFPsQuIgh+R+liB98vzGae06b6V9qbhF
         k7dg==
X-Forwarded-Encrypted: i=1; AL+hErHvKjSpRWORWvu4/fnpHG1OQ40TIHCTnVjGQSJO6bjxrzO23mf6aW9VAxevdoL7IL/YUJTIGsE4oAJ4IWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT0Jujf8/n8wj4/n8rnBtWtwwnyi7P1PAQh65kDI/QvmHbjB9e
	w2T4RClSwtbKVkZnEo07Mb61Za5rJDi54YXi3jcydgcLWaJKxruDHQvr
X-Gm-Gg: AZFdTZce3Kn7+fQMrf0EvBxrvWmOxfBxCr/eSW0730JVa3Po0rxfZFu+LPV/sm8LG6D
	YckDrDQ//T+WCz7k0lYyEHB6dO092SbMYnWUz3ZgnkKfa8FT/xw/UerS8o63+g6RdfUAeR5bHhp
	Mc5jHbZZZZG5wcH37bFC10LA/rT1sjmcbUEBNgf0iPYvsmr6FhdtUSa/UcKB2bhHW9ypURRUkgg
	1tnA+7He35+hgqMF9tx/EPkZmOu5vSvheAepOGsyo4Kat3UrLFpqNKgxaJ69t7jYRR0sKj/llm5
	CSK9STGQYdthYcH4ZHHeHLY5uDqyT6S/Fv+taU1i+a9XxmPi3Id6bx8ZC/oOffniC+XcLBhLiLv
	iQ+B0+THBMTYhtCedGIkweDfU0teSqnav339ONnekOncq2bOzGHr3J+C1u84l7RZIJG/vojU5la
	V4MHibwLdr9wo1ZmJhLfXa6RHwu7hjHsKo0+nDtxU7+B+dFOEBRB3MAne+j2wlD+vxziBjqFaDX
	+bG3fc7V5xZitWzBualL9GFe5Pe0jrZfZsh0bh+sDT66gHPOIRHwk9W8L1WiajWviEb5TiE/IO0
	Y0EXC1aFuSijLbxb+L8savUCfXqIkgdOM/YIwVElXOZOZGHPOLQpmHQ17AsRqAkRAKxhC2VF2DS
	R+c+0Oybc
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr2022980eec.1.1797962604294;
        Tue, 22 Dec 2026 10:03:24 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm37890149eec.6.2026.12.22.10.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:23 -0800 (PST)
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
Subject: [PATCH v4 1/6] perf dso: Look for debug info in perf's build-id cache
Date: Tue, 22 Dec 2026 18:03:16 +0000
Message-ID: <3931478d-42a4-4bed-b576-f535893b0a22@gmail.com>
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

Loading symbols also searches perf's build-id cache. A separate debug
file or a cached copy of the binary can be the only source of unwind
information for a DSO.

When a caller only needs to identify the DSOs in a callchain, libdw
will unwind without loading symbols. Its debug info search needs to
consider both cached files to preserve that coverage.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/dso.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index ce98613868e7..6ee3d88f5894 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2221,11 +2221,13 @@ void dso__set_symsrc_filename(struct dso *dso, char *val)
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
+		DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO,
 		DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
 		DSO_BINARY_TYPE__UBUNTU_DEBUGINFO,
 		DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO,
 		DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO,
 		DSO_BINARY_TYPE__BUILDID_DEBUGINFO,
+		DSO_BINARY_TYPE__BUILD_ID_CACHE,
 		DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
 		DSO_BINARY_TYPE__DEBUGLINK,
 		DSO_BINARY_TYPE__NOT_FOUND,
@@ -2254,7 +2256,6 @@ void dso__find_dbginfo_type(struct dso *dso)
 		}
 	}
 
-	/* Otherwise check distro debug locations */
 	for (type = dbginfo_types; *type != DSO_BINARY_TYPE__NOT_FOUND; type++) {
 		path = dso__get_filename(dso, "", &decomp, *type);
 		if (path == NULL)
-- 
2.53.1-Meta

