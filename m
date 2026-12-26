Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267271;
	b=OBDA9fT9o/zarEHbOIhCb6E5AlPIBlGL1ADi8ozMCu+3ZO49+NX48aCLA1W0pwAbdZQB
	 K7LJA0qO7mI5+zggTb7tlTgrYm8pLS3HKFqafQeA7oRfLQAOTj0ViV069Fusast2bKvpv
	 f+KSUZBjDcx0EnCRf0Zq63TqnHqf44cXjQHFIwoAZaimsTUupSQNtnL6ySNHYoYytihQp
	 N5WRj6Z4MSLtJGifSAINmBbcB9/i/RLFh6g4XmJ4OcmSE2yRkN2cKDyp9nfWSmj3DkEOS
	 tSfE2T+eBo1Fwps3tpfkcYVKkGB7dh1UrJg6ZYrVXoKN3Nw/o+oV3ZuZts/WlX4mktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
	b=a23CQuXrEG4U9DdJ0mhMFdpbL9IlWkSb3nwlcmbZ5KChHgos7Z+FiWP1cqdLcnzN8HSm
	 FaHqfgmn6gE2OALps3X7GKZ4HcCPcvzWKYfWW1KA4ttriPM0JgG6qSBflw9OB/vwQqVan
	 xrE4gtYuUzSY5QVX1e0HjrKhDxQ6l7uJOJtF5O2QyeDAjh2NmnC8/Ndol1bC5lvavAonD
	 pj8OqFpG1DNk6sbPTWydSpFlzGFQTK31YcFu8XjMMk4lIB8FqL/ckzeDH93ciuK4iOmWI
	 7Qfdg8zz1pyV+7YFEyy5aCYmOJc5kdRbhlcErq14ZELKXI7MdgF/Dvo9OviRi2WOSVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ECD606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66ECD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a104417eso33407795ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267270; x=1798872070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=UFNUtM+twTTAYynOrCxukAwb1JeB36DHav6O6whHDhDN8TxH8XlUGYeFmZdfFfct97
         jppJg12HGu7wkrWqueUYk1AESd7sMUVk0eDwdWQ/zSLIdh2GvyuGaHLp/LlHdEYXtG0/
         L70ef3HcerGgADWaNjDf2FbcbsSajdD99EYeHg60a/1jSJ+8bu9kU21rGjGZaqx+82Jd
         dED4X/V70S6f2S1Y2M0prHSQnQtTM/QqMByhgcrLxG4D+gHTaUrWQzWbXRzUD7vPHAXK
         W2BwbCd1IiX5vjv6TH+p8SieTV8j+pMdQ0DMyiLwLmg+TbK9P0lUJOUPWiZpga22xu6w
         7/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267270; x=1798872070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=1ql4lQtNX937b6hBGjUqhffPD5rj3mXPZHmnBZw0b9ZQiBpCNSdjM9ymmGN8AEBoZH
         bRC1oaCC5b74IJf2NKjMU6hqif9HfWqK4cFUb8LiE9O/YTSuy4bQG5DEcLvH1KccUVjf
         sgIkI6tuRtalDohIT9qJZDJcKp15rX6P0MwrkZ9VWEcwFtqZ7AGqi7u9xt49XrXfr0Hd
         JOtkUqJXySZxUngKJP4ViZiLdS2T1vK6S5ueisxv0hniIC7w/ruWpC7B85lPXaIAHNAT
         gbd+u5oE0D1EC4AN55cdzvDjE3Sn0ZI3uEycL6muKFQylde4huBEkO5jZLSLeHqbN/4s
         wm3A==
X-Forwarded-Encrypted: i=1; AL+hErGEFl/oBmpKTFPYkZfzOzkwVEICtb+pGU/3qNJE1HXRPM9y566YI4wk5Ll3KSJwtB2vY+plG6qI9CxgR4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFffoSP8SRkimBXCFtND7AcQ/3M8YJra0qauO6T/ezsWLSJd6ag
	4rtT7sF3XEpVGDEl0+QqqDt8PCzXlngA0TQXXE2qK9HPrQL2CBIwV31m
X-Gm-Gg: AZFdTZesYWO2XitFt7gLf1Mq8GsPwyOHhHc1gQSaFfwrI00U82Orv/xmLSL0+iSWm34
	TVV0DmNIw6IIG+Ni971GPNwSsKoB4E18cSmzkW3zQ/NiHoJbFIn5h7SxbYFZ6gRdECalgTZqUsz
	uN3sb1R/ZkDcKxvoUXmjPsgT2/tJ78bfLHeBpLO+sP+8rs8BkoQrSTkPAb2SOF6RyP8rS/ASC9R
	dY/18JFMAn2IyZWbrRAmWfd0pa6RFrU3hUcMeblo+Xv0rXToW8ZMnIKaX4vky0qBIbpPKJgpqBe
	r+OG6ah0/nRedjtl/eideKVsSqQSrCrJo5471/3cPh1Zrtyo43BycMHJiJ6jiKncT52RFyQKAou
	z411KYN7T+2lNZjlz7DnPmU5eB4FN7BR+RvsTMSZsIrzwBIlj7EM2H9mO5A524Q2iAXpW5yfp9O
	q094t5aegvSzsz/aTlDE27FuscbUbqK+Q8byX9a+6qjTOjDriBfBtKiv1uJ11JsBd2KxO4NY8o3
	AkZzUA/ebqhepE6SsQG2xj8M5AAem8ywgCXqibEU7/fWBzGBA3E+tFXj4VuvXtq1drctHpsCYXW
	fjnH1pzuSwdhJsw4x8lKvdNqFC2rcEd+uxPFgUgSiyVSZyI8Rrufs4zfTDoaYBm8ZUk/B4/dBjG
	RPaexU2bRqNAoOa+JugIP
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr102820555ad.2.1798267269255;
        Fri, 25 Dec 2026 22:41:09 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:08 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 2/2] bpftool: Show the expected attach type in prog show
Date: Sat, 26 Dec 2026 14:38:47 +0800
Message-ID: <20261226063847.400359-3-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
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

Include expected_attach_type in both plain and JSON output. Omit the
field when the attach type is unspecified or the field holds a
struct_ops member index.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 tools/bpf/bpftool/prog.c | 43 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 1d048f194ba0..eae005fc864f 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -443,7 +443,32 @@ static void print_prog_header_json(struct bpf_prog_info *info, int fd)
 		jsonw_uint_field(json_wtr, "recursion_misses", info->recursion_misses);
 }
 
-static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
+static void show_expected_attach_type(const struct bpf_prog_info *info)
+{
+	__u32 type = info->expected_attach_type;
+	const char *name;
+
+	/* struct_ops stores a member index in expected_attach_type. */
+	if (info->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return;
+	if (!type && info->type != BPF_PROG_TYPE_CGROUP_SKB)
+		return;
+
+	name = libbpf_bpf_attach_type_str(type);
+	if (json_output) {
+		if (name)
+			jsonw_string_field(json_wtr, "expected_attach_type", name);
+		else
+			jsonw_uint_field(json_wtr, "expected_attach_type", type);
+	} else if (name) {
+		printf("\n\texpected_attach_type %s", name);
+	} else {
+		printf("\n\texpected_attach_type %u", type);
+	}
+}
+
+static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned,
+			    bool has_attach_type)
 {
 	char *memlock;
 
@@ -483,6 +508,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
 
@@ -532,7 +560,8 @@ static void print_prog_header_plain(struct bpf_prog_info *info, int fd)
 	printf("\n");
 }
 
-static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
+static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned,
+			     bool has_attach_type)
 {
 	char *memlock;
 
@@ -575,6 +604,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		printf("\n\towner_prog_id %u", info->owner_prog_id);
 
@@ -589,6 +621,7 @@ static int show_prog(int fd)
 {
 	struct bpf_prog_info info = {};
 	__u32 len = sizeof(info);
+	bool has_attach_type;
 	int err;
 
 	err = bpf_prog_get_info_by_fd(fd, &info, &len);
@@ -597,10 +630,12 @@ static int show_prog(int fd)
 		return -1;
 	}
 
+	has_attach_type = !err &&
+		len >= offsetofend(struct bpf_prog_info, expected_attach_type);
 	if (json_output)
-		print_prog_json(&info, fd, err == -ENODEV);
+		print_prog_json(&info, fd, err == -ENODEV, has_attach_type);
 	else
-		print_prog_plain(&info, fd, err == -ENODEV);
+		print_prog_plain(&info, fd, err == -ENODEV, has_attach_type);
 
 	return 0;
 }
-- 
2.43.0

