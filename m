Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043367;
	b=TgxGQMRPfN3squgNLo+tEHSFWrMT2IE0fL/yqh/LYU6hFRKRkyEVS5862ilMjrGa9h8c
	 iHmo+jK4avcU9kk6Fv6MrJ2vt27bgv2F7fHAmwpNYXcllYNFw/e0aGAGkMUrG0DucET3B
	 ZXXKhce5oak8lwoxhsQBuEzZKvZ/lFPnt6uGRbVe/7HZ2JFpa/LTQcZQQv2ejCzHCsT4D
	 4sRGPFkF7cTGCfRisTy1Zt+ltl+WzfteTH8h6cGBYIqnhE5ganCq07rjT5moLh2l6d9jO
	 /IYAIVEIzQr81Bmx9aD0rjXwEc9WxgglFjJQ4gFXbzftOEjMnrBHmSGk/8Fe67JCFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
	b=Fcfk3t5pNsRM1EBQoofrv+UcOF8FRlCfKf8sMhcndIRCLJEQj063DADan8+SEGtNkmpz
	 LkVXI7jlqshto5ULs3gPVJd7teOmKylJsZ1nqdGfxBMlSIHO4rhiIHN5aeNInjOkw+buF
	 XCpxlCRVzjI8P3/uhtFl8Lo75r7GH9S9MkrcJSxq92oMsugdlcnROgWv69cc7UU42oYYN
	 zc2HDJsso6pLdKqGMddzes951Rp54Pu6v8yRi/c/h6KP/XocFK9hO6cDI/CvkSJBBUWhE
	 jNHZ7KhPWuJHEE74CEaRAlNu5xa+Eudmb/wcJjxh6/kxxldPZ+Ws3S+Ha9jDu2+GA2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEA3606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEA3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso93842595e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043365; x=1796648165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=h226QoWEvYfwuwVSSjoZPJkWjH2YX3JjHhKzmDn9FejalxeMLWbtFZJQczAWpW31fh
         5rxW8Pb6ovGoPUD1jpInXomLlABj7HeDqJj/YUr3BqBtsJoysT+8VWdKYdo1+txCLVIr
         gagEdqPhDbmbEUjLAD3fdmVw7oOqFK9dBwhoxgqCzCO6BJm0uvI3KNfzYQuJjlh52OV3
         Et9lJBhLVkxVMl1lbilYrReln7DYPGPghkKeM5HdrjguVQHHdlinG2wmE0+akDFo7FaE
         aUT/01ONKmm9gCDSLLvlHepUCtxhMc+MCxJBx9gTPbQwuZn6n7FMcz1qHbxB96mfIAfE
         VIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043365; x=1796648165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=BOVH8K8oCFHdWKFaUIszvw27HHLlx/+8Vr0OQLSCDhYbEydTHqbqr6rJDf0dPXl10t
         5/AG4eAbOJAjM3jTjNhH+9DCKPNW5/p8VjBWFu/M2EBOPqF5GoIw58QKBxDc6PypEZhz
         bFgs/pS/U4aDUtgx8tFSyncTHdiNrv5hsAkET9gNWL0WiY6FcaXytKzXzYBtqXuabfkN
         rfy5PyzeWaLXdMkT4gYbGtX5mmeKWsvnEw3gGw8rxw5ffQ+IojqsQWjrMu2wwcZlxAvw
         SzlwovNKzUOuE4JSFHDhPIN9sPrj98AIWsHojTWXwVJ/BJ/w3w2deSomslxL0JQEvHic
         DG1g==
X-Forwarded-Encrypted: i=1; AL+hErGg0PT6wbtTYkJAOwJrf7odf5/6eMqnrn+2vZM/ZxjIuythu2+MIS1BAwTl48lveXhmVAMTiEyZcPcaIRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rv4fpfAG5mcN4e/hpm8dSn9XyNyN+e+eRJDU6KyHpnqmZe3uu
	9Z64siYoesOOO0XpWSQdayoKQo2JFyZBS99HBinKIg/XQ6hh17eX1ODyW587MQxnFnk=
X-Gm-Gg: AZFdTZc8zXfms7QJU0IiTPYonGrrmlt+ozKqrvCgI0KC8AkNQBkW97r56OO48xDlppz
	zBpdcFANiHl/eJUppbeSUhBFkuxiMEZLq8c/niiiKTowr0h6e6uQMu3fMQDe0z6DuRL1I1qGCsQ
	gyxClEFRZ8lFAL9cDNhJ+WZC3k5BWO8w98tgKFnwpN4LPFHrum5TsKhgCW5JF36NVvBcKYOeNKN
	dGEp3Avk0qjEWZqfJazby84m8YN1GjE44QWxA8M2OfXmJO9OmiG2s8kIit+NuXkw2/lR7/gN74+
	tA8cw5ME2mGo42OATYuIWOULt7LqqhMqtRfQBuRbAO14uPBYJS236YNOQOSMl2MhLZrETwkbkyn
	FiI+PKk4G9ilrxC3vYM1J1lTatsaKFL6XhbXCu6K9LJtXY7K1HCDHOVamINoCfYYcoyuh6DoN7i
	ES69mNfsroZ7m/CtM13O7fcliBPIvT+tqzU7HjwTahOsPCbnVEDylxVvQThaPXAE8MsNLxz1nCv
	+OknruWAHr7tzrvMsXSkjNI6dpAgNhw4bf3Lb48WVs4k3gsKbqKEN3gbgp1TTT0JShaSJ6fnoie
	agpeyJzuy2ATGwY98UNcDGDVAECERn53
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bb88813462mr564769215e9.20.1796043365044;
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:17 +0000
Subject: [PATCH v5 05/19] perf test: cs-etm: Increase window size in
 disassembly test
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-5-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

When we increase the default timestamp interval in a later commit, less
trace will be recorded. At the moment the amount of trace overflows the
64K buffer, so the exit snapshot trace is what happened at the end of
the process rather than the beginning. With the new default interval,
the entire execution will be contained in one buffer and the first few
samples are always various instruction and data faults. These go to the
kernel so don't result in ranges that can be disassembled.

Increase the window to 6 samples to ensure something with a branch can
be disassembled even with the fault samples.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index d298b18154b2..236c4160e480 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=2 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else
@@ -62,7 +62,7 @@ fi
 echo "Testing userspace disassembly"
 perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
-	-d --stop-sample=2 2> /dev/null > ${file}
+	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}
 echo "Found userspace branches"
 

-- 
2.43.0

