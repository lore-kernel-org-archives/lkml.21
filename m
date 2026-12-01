Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109166;
	b=vJrfB0gtS3V1tfdXidOSGpobEW/Gc+0eYjV76HAOpk6IZD71u6T0vjCtIttDGGED4Coq
	 x5bUicEPdfFYTkr/3En1sm9ehP3AIH3aPQ/O2PNvAaG1m+5OAMgmMJaklxwTySotwyYEC
	 bLnmxesZnaXh14iYlx95KUm8LokrNh/wUEJI6hvdyzatv4aodrAkDCTWAuiglEdrppNw1
	 oUZKEKyWjx74fLkTvTnebovBo1hXKXSNjnSXOGFpkFavQgPjVafVoXiri5AXhqSpsloGq
	 L8dbV5KfBDCerush3p16AA37EZslDke65jafV5YuR+vt43Nw/AwHA8khg6qxaPFtA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
	b=Xtqd8apTwXpZXNaC++78gaiIymRsiYPX365d9qzIT5H+O8gnLaG4N8F+b3+6Dx4yTIdN
	 xrwKNRzR/VpVKX/1N03Ob3nZTQ5zfW2WMxMins22Iv6RKS06C7a0zDqNTRMsTtUhl864S
	 5/MZcCZKUNeYXE76HUc8zqIjN3wGMr7pLdfcI7Lfdr4UhG8ZP45BGrAvIW0R6adDKoY/+
	 J8cvnZ13liZcqvpIKpZJsMVHxcJm5R/V5H6g4c1xxA2baun3qnh9RTIz9wSE9UD52/jcN
	 PVe/6Bfv4wItY5Sj7+KRfTLIO259Y9dtaQPxJnD6EiswuROlX8GgTbpLd6iTt8tg5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FO/A2iO/";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0110606A682
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0110606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FO/A2iO/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b75c0f5fe8so1939784a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109155; x=1796713955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=FO/A2iO/c10JUdFZU18aR3PAnQhmaWFIRWT2+XLQdmtZdr0qpyAPeJUoQqmvIb37Ha
         G3OWZo7iJmpLF4ZrSLBDAN3RQWONB8KpMhl07rk7jOnhjNRh36paNNn1y3RDnVXIN7K6
         UxVa7DlAH9h/SgrhBCNkM4sFNJQRbzU26+KAgL8yCadA3019/E+HHkElBYXzGrLKcwyy
         iujt13qTDILZyOCkYzi2brPWIcVVcMNBi6mvMVSHnGnDpk9R+M8vy0UsARKL5Uj0XUg2
         nKi5+YADHceHV/cKf+fpVCG40zSowfmrcZUjF8fD4tDysdtWkfKFKfDNh7J+pSSQhP1o
         6Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109155; x=1796713955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afuEn+fTWtxwoY+AOvVFfOeJIlm1wspbK0tiq7QXcXE=;
        b=JLaQrfeho7Mk1ytytVFO7Bzo92e0qXDBtyBvUg+h3yA+NnIaL/d6zDdgA+tNtT9Bd4
         Xddzb3TwuDbQU6ibIhf7eBKGmodTnBBg+oO3kBcNxJQ1SLjO5oey5u6sAGZfiogSha7l
         zqBnHsuIn9r3xl+gx1epx5yL9UPGMHAIOo/ZPCuOfGGlV50QaZTomwtSfsElx82LmDzw
         yiCBJBgXUEpDsfy+jczD8zcHMkqVy/1RHmj05KSXyQWN5kF1B7UxMfrqNudRQ+KlK5Gv
         zbnnethVlEeKpQJm3+tJWJlDM9UA6YNFzmRbE8El+TOKsoUUNYuZIbYOzc8+qIGfPDpV
         OIBQ==
X-Forwarded-Encrypted: i=1; AL+hErHMTl0BQfzrAudnPS24fRF4x5gVd9wSo2CDYZGOFBTWUYqb01CTQYdHsSUgs9MRN8dGtAR97oCGhTb2v2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Amjgxr8gV7LT7mTo/6LsvFMhpfq32HuORUVN4tB02LVrjqCBd
	mWQBr/JsUfYCm3qxae2U2TTJUrnpoYURe0Ze0mJBaQOqWiqg894A097s
X-Gm-Gg: AZFdTZdyzIvPqUS13igjoOASvSV6Ptd/FEFvvxGPEbK9bKxx2sQuu1FWmWRWqlZaePr
	QtrRAeqRYqCAiuKchXlK//sclBM7h2bqMrRNi9cPR69zJ7KF3fZ8xuAfr5TM6Rr/0hrL9Pw2Myc
	ZPeexBI12WjdHDajC/zrebZTK1297uJCK4/AIVZ4ORjxcidLnXQxHGhxwsTXg0poF4K5P06mNg0
	XXug7RAvIhwOXcvrNP1MrhmkN9hwTum13RACDtfkxFcH+tKQmJzNe9KR+Rl2Dkx+CUgZB5xgW+i
	IJJb6LFqxQEWUcK7owFVpnloFV86tYM0r5VaEgI7GyOdWMekP9N+xPCwKNFf+2FrX4eyuFbfB8s
	+KEFvDeo0TkfEDlkFQGgWljTovQ2R9JncQXnzIf5U0O3YDss+K/MRz0oDml172Tr5tRBwQxVFuk
	1/Dnbd1m6IBkMfIWHsVsLZjIDLZN2wqCOvrzZjTwAlTo02sjKwz5cviTegRTKW1o3mW8ZHhhlqO
	zWn40tRkXD2YmbnzwcI4EVAGNwZK+z3vIv2LFYKSHhd+jKKfoUC3Z4/kPoz4fhfRSKYg8yJrljB
	OU3e1BlGvCvwp4ujbFJ73ioiIXpKwL04ZP/r6yEogKKs405qNR91a/Juc30Dqb/ELvqsdKTxug=
	=
X-Received: by 2002:a17:907:e83:b0:c50:a6c8:2606 with SMTP id a640c23a62f3a-c513a1cf79fmr2696618466b.0.1796109154872;
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:34 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 2/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:06 +0100
Message-ID: <20261201071206.7311-3-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

chk_channels() reports mismatches with a "fail" line but never sets
ret, so the script exits 0 even when channel counts are wrong. Every
other check helper in the file (__chk_flag, chk_xdp_feature, chk_gro)
sets ret=1 on failure, and all chk_channels() call sites expect the
check to pass. Set ret=1 on mismatch.

Three more checks in veth.sh print "fail - set operation successful
?!?" without setting ret: "bad setting: XDP with RX nr less than TX",
"bad setting: reducing RX nr below peer TX with XDP set", and "bad
setting: increasing peer TX nr above RX with XDP set". A kernel that
wrongly accepts any of these invalid operations would be reported yet
the script would still exit 0. Wrap each fail branch so it sets ret=1.

Reported-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://lore.kernel.org/all/CAG4wq-cd01i7YrcFPmma=BXUcwn_PK=wneKW=vyEBYzQ3Bn7QA@mail.gmail.com/
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index bd0d19c49b7cd..a7aa1a677916a 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -192,6 +192,7 @@ chk_channels() {
 		echo " ok "
 	else
 		echo " fail rx:$rx:$cur_rx tx:$tx:$cur_tx combined:n/a:$cur_combined"
+		ret=1
 	fi
 }
 
@@ -579,9 +580,13 @@ if [ $CPUS -gt 1 ]; then
 	ip netns exec $NS_DST ethtool -L veth$DST rx 1 tx 2 2>/dev/null
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 1 tx 2 2>/dev/null
 	printf "%-60s" "bad setting: XDP with RX nr less than TX"
-	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
-		section xdp 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
+		section xdp 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 
 	# the following tests will run with multiple channels active
 	ip netns exec $NS_SRC ethtool -L veth$SRC rx 2
@@ -589,16 +594,24 @@ if [ $CPUS -gt 1 ]; then
 	ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} \
 		section xdp 2>/dev/null
 	printf "%-60s" "bad setting: reducing RX nr below peer TX with XDP set"
-	ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_DST ethtool -L veth$DST rx 1 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	CUR_RX=2
 	CUR_TX=2
 fi
 
 if [ $CPUS -gt 2 ]; then
 	printf "%-60s" "bad setting: increasing peer TX nr above RX with XDP set"
-	ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null &&\
-		echo "fail - set operation successful ?!?" || echo " ok "
+	if ip netns exec $NS_SRC ethtool -L veth$SRC tx 3 2>/dev/null; then
+		echo "fail - set operation successful ?!?"
+		ret=1
+	else
+		echo " ok "
+	fi
 	chk_channels "setting invalid channels nr" $DST 2 2
 fi
 
-- 
2.43.0

