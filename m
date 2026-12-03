Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341703;
	b=myXD/TU7dUEo0bqb/+4CWqOavRpxlJKMwrNLj6VCLjG0hh6E8/zDZjIwBzmtdIgxiaXO
	 kBdD28TAfgPLHM93oN8a3EfVa6bY+bcyMKBwXS7ugZqrh9cB8GXznwg69DWbB7l6pUPrD
	 Bx5w8oPY6v9H4BssuitEtUxcwHPgoM584kjw7k/OjinZamGmMjYxFG3iwDbK9y0jiXDLe
	 04JN6XlX8WVeN6rQJFIgAlhfwOFVtBRb1oXf4ar4s3H+8rirdBynlAHBJP7EYUAfGqamw
	 3ACeeA3KWx/avUK1DxSR5KzKufGkGkGBoCK/n1wJncM0iC4o3pNxE+Jr95oW56jhPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
	b=evaz0kBCLkSSkpjfuLK57ZN09tJl2m7Gn/E6voViIzEHVl8BAmJB0mViCPbZLCi7tuR9
	 me4UU4coX4bHMiQrNGS12AawhqP/J+NKvp34gvMDUtMa4xQpbvusNMx4Rm2Piwsa7w4kb
	 c4kqkRjQlrSkYO6YFJzEBjGcjkeyhpqV50i4kyXON9mmdC9uL6PaWlc00CAyr52yjfGQu
	 3CHg6uaM/ouQYA+/KAaAs0hjfwGYtPUz4hppM6b1NRLJbq8mpPnHabHfiEPPKwr2ing01
	 vI3jMr4CXmsjPxOl48dAxnHr6aIjA7MQ3J459MDV0zu9hEOsCDH/YWuSAimcJM/Brpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj;
	arc=none smtp.remote-ip=209.85.128.100
Received: from mail-wm1-f100.google.com (mail-wm1-f100.google.com [209.85.128.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64689606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64689606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj
Received: by mail-wm1-f100.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2590355e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796341702; x=1796946502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=uUOun9Bj4G9/bD7YkVsKP2fixJA3j8QK+JB+Bw41sKnDwzKsJT1Qht9v9gaKgisccp
         adCDIIHdLEhO87Pg+oRLoymQq2g6JFjwtj1Qk4Am5z6lwjTqkUil9M4nlCNQhKA5GL3/
         VA+6H1+E6sSTYj8OxIhWQ1VOpvbxOTZgPMfkgmvYIE3dgvDbs+MHZkUWU/1Kh9sExoJB
         mwwQz6b2FamtrANIBcrnz9ZAyEONqN8VfZdC+g+waeJl5Sa9wx7U3LUzdRk2jg7VagFe
         NUHsodJ01Q4jD7xfKq0J9HfDUjfX02PUx674CwExIqYa7Mm+gCqy+IB8W9N3S9GVagI/
         HXrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341702; x=1796946502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=XR8oRh37bkUJTsiSN+cCgLpUvoI4qRJTY6Irm6gb4f+SZXhujHfxeKJtAqokWTEAWj
         ffVccuQ/C2+iXO2GAVdLICf8mBBxS5so9Ay8pBKl+UU+ZNRCLw9fPOOIPQOimHFnszIw
         ey7+Gq2NWjy7Io8YcHni7Xd+VAQKGRWsAOnm46ITMvVD8BdbM9yE1qQGMH46rGfvlQhg
         ICStKbVCKL5FPGFynB/W8JHHM2TbfgIB6TS2C5+GTSxgsyQ7/jqezNAs4mo6GgFQMPgE
         NMAxmhDwFptyS2/RcKfppNmf+dIwiDljili/v5TU72z4D8XLykfBRGuxZM+sKeHyz4nT
         IStw==
X-Forwarded-Encrypted: i=1; AL+hErFw8xFBn26O9xdsNFWNxUjM/czhzXWstB2PUeLN/WhjLVm8R6d02s9L566FI1sVjDJUiVw7fLJMgnloE6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PCkTaMKZMSJXb6BQITgaqSssEMarvIHkIovtoLoQHfO4Vn+Lh
	3qAfdRe7dsNAwVVe4pEAPLwnC8SWmAo2KJQN8Xv+W/VUo0k6ZdFbJwayQR2G7pFZQ/BAvwwzHtc
	V4jHdKasQ4/fALps85xIhf8pibwb16wWohdi0
X-Gm-Gg: AZFdTZdJHRdnMFZyeUxsgnRG8mQCPoP5XDVCys+RuiqEBJvAd9tt76d/Tj7Miw44KdV
	YG7LLqyPzDZom+pwujjLoU85KbaeFcyHj35n3MCjfFNiGRlIu6SA65CyaQm232khIWgxI7Ucf9J
	weivYs2d/xC5hy6wesiQWcyAVyyIKk1P9AdCiOnT66Tfr0O+dL8hbGDOZTvmFbTboLsG4MbjDgN
	3GkIhVRUseHOReFzJfpAHgAd4oQRyon0xf1YO+6ZUP8nu5nJfTQqBc8aHIoOuwZmHjkNioUXKhW
	DcMuj87UynXgknrBHNm6AFAcMofUPwGqi/yL5NbWVFyoS5MRcRvA+jldfB+HnfCZZe8iFmcgbKN
	5kuRVAWfd9aq3cb8ofAb0UBz2fDf3hKCU2+bLT0U=
X-Received: by 2002:a05:600c:8b71:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bbeb8f95a9mr3526545e9.32.1796341701774;
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbea12e657sm1661775e9.11.2026.12.03.15.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5C28334103F;
	Thu,  3 Dec 2026 15:48:20 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Thu,  3 Dec 2026 23:47:19 +0000
Message-ID: <20261203234720.2428689-3-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

Extend ipv6_mpath_select to check that, for a destination hashed to each
member of a multipath nexthop group, the reported source address belongs
to the device of the selected nexthop. Without "ipv6: Use the selected
nexthop for source address selection", the source address always comes
from the first nexthop's device and the check fails for the other
member.

Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v2:
- New patch

 tools/testing/selftests/net/fib_nexthops.sh | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..cdc8d53d87ac 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -387,6 +387,16 @@ get_route_dev()
 	fi
 }
 
+get_route_prefsrc()
+{
+	local pfx="$1"
+	local out
+
+	if out=$($IP -j route get "$pfx" | jq -re ".[0].prefsrc"); then
+		echo "$out"
+	fi
+}
+
 check_route_dev()
 {
 	local pfx="$1"
@@ -867,6 +877,31 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	# The source address must belong to the selected nexthop's device,
+	# not the device of the group's first nexthop.
+	local -A srcs
+	srcs=([veth1]=2001:db8:91::1 [veth3]=2001:db8:92::1)
+	rc=0
+	for dev in veth1 veth3; do
+		match=0
+		for h in {1..65535}; do
+			addr=$(printf "2001:db8:101::%x" $h)
+			if [ "$(get_route_dev "$addr")" = "$dev" ]; then
+				match=1
+				break
+			fi
+		done
+		if (( match == 0 )); then
+			echo "SKIP: Did not find a route using device $dev"
+			return $ksft_skip
+		fi
+		if ! check_output "$(get_route_prefsrc "$addr")" "${srcs[$dev]}"; then
+			rc=1
+			break
+		fi
+	done
+	log_test $rc 0 "Source address of selected multipath nexthop"
+
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

