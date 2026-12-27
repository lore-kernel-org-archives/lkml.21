Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390921;
	b=kLcm8Gm1f7kJ0KVP8E7EcgljUEbQg1ge+TJJZI7ggvddiv/4dTjGow+2mWYZpRSYNws2
	 ztuSmyyWyu1bpp2J4C39QE9KN5hGE94NAqtAykYOf0K5bwQvWPOrCGMlmwpYg68NX8oqp
	 2lT6cPrcWKjaPeHZOZmGuuTTPnnu/CCVmsqdu53UfbrN5rVJzAHq4DHVKWXIQfZv1qnfF
	 gug6oYi9ZOHq814RwzSTUzCoqoF+Jg+93b3ZfOeP2XJ2HAJR9t4+HH8JY6z0GaH0gGZqc
	 Dcc6K0V5UJwFziEbUnPo9CDDv3KAOTvzftzUg+X+fRmW9/QnKF1kZavGy6sNxcjXUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
	b=i6aUaO35M8UGACyF22D896QvJP6ahHlxMscKJX85RIpDRX951vaJxhh3FffPN7nlh4Nb
	 cIZlogOwV09yqG9Sgpnf0neZu93vm+J7cVfCKRm7QTvsppYw7XtUUVe3XJH6FLM6df0fs
	 CTylS3SJj338OlppUDGA3cxOUBdg1bXJlRMhuuPG4qKyOCWa/K9CyaWspDDuMY76/KxJB
	 NUbUV8fYjRnooipQAl7207x+afHAQeLtb3mGNYzW8/pPT7GSVgqKcnKck1JRwxkcSCvhL
	 pfGx6EiJntRvl0iovxb9UlSXGC+Qq5B6ubgBxoQFSIo0mUp9sbxOx6GiuPSXU0Fr4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33664606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33664606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1986754b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390920; x=1798995720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=bvic0NHHrEx3x96IQPHnMjgge+WYfS6hqrBcMzOBA1xdIF7Rvo/vZkKtnMEknSxxoz
         FTbbYCD/uHVnNVjOERDSAOCZ5tOxq7iwmp9tOsivNRbtZYbHU+VPMqdOPsMX5zvAnlft
         fMIBegfB4Tru0IFLcdV0dyWetYg9eNZXa/z0R1JAI0lfeKv30xYbQQu7LQEPMVLCn86O
         VyuCZ8F73/nPX9iERV+bA2n9wa0nz/lEkM0w4u/JmG7na1US3A7xghoGQolELxGiea67
         58RNzYrC5m7wRw6Kq11ynALdvNfouBxJ1sJfiSj4+1/THCBuNe3O/x63CbYImrgzclS1
         2gfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390920; x=1798995720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=cKtouJFxmsCPZi59leXl/+j+Rp+b36dKo1ch5Xpij2gzqoOkTAgmy2rhqPAT+ogQFD
         QQYfJo196Y7D7eqNX05B2R9C2QX9KZuL/ZjzgqnaEpSTGWckogOd1AfNL1fJIwegaMUL
         bj5ZqzxFk6xdpjdJfqrW08SefMuoLQcVoUNrC/riYwjqPUPYVCg9I/GPsYwNMGJpJby4
         C9wCarZaWQxNwQM7pdh4H7VJh7ljbkw2eJ842xv6OQKlAabq4e8WEXHcTz5VF2rIlUAH
         XHHipKgzMURTx5/SPJFAIA68lawJ2P/RPQSmamkhUKH9ZTHwuc9C+HRvgDKDz9IKKQUs
         hnag==
X-Forwarded-Encrypted: i=1; AL+hErHkKG9pUkNkak0W/YU+aCpyH3zaA0P+4SCkAv8/Zcf2+3h2OTvQyexNyu6J/cB2ux8WOkcg5Xg4IYIMNmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsuSG0UKJ2o27EOAv8AN6oSjwGTVlI4yFBu2zWgMEKuPjK9Zom
	fHz7bI9sK+oWZ/2yFmbDtK94xUVUMlPAsQUkGP3ErI+ur4oj7ErzlYiY
X-Gm-Gg: AZFdTZd4SYb4l0ao/nsUoFTus9vgi+pgmjC9La1h+drkyFL0GhyU/Qf6bZXGwuSCfRu
	sMmfLs79fkskMxYMle1woBJmc+5X8pD5YuovTeZuiDW2iQOG/H4cCgPzmgZBAPzCp8EHqz8abnm
	v1TFihSPel3F6gHEIACJlDmRTvRCNzE+Qh1gjLse6MtEhswTTO9yUc3fm3Akh0rtZN0VrXuraKS
	uiJ8NNJcJumzlcuoYTQV27WlVISFWjYEsPYolbqCIZPRiHJssAYyGsc25NFufAYbOP1TV0Qd/i7
	0AqSH6S/TxLjUoRAxC4g/aDs+FilK/l3lbqRHCRVdX1cjVP/7U88Zs44CaBAcfp+XUCxRicTawk
	mGz6+bkzBasS+ay8WaQt9bq5jAvi7+qzRqPyrnE/o2NAW9/S3OqsPO5KAZsXMFhgLAy/N/aZrrY
	UnkQgTPCoYxI8OeL+nTnSsAR6IpHhXeTrcHUzViipyPxMJ7UvPC/1G8Ceuqwa56TXsaP2itzNGx
	OPs7TC0sZ+tvGzml/DFW8NajnqnMwO2Ke3KLEsEJNTdJrtyOmkWt+MOW2A5M3PDEibAF7RiCJeV
	8O/uHRCd7BtWSyqNMPdHruEScD400nsV4rdch7HSKY4CqhOeAGrrWpnsdDCkROhZK76XnYy/xGi
	Y/J4uGL2fpdY52tIUYy3p5bmsgToggWxAaRMbZccr6tAEeKCR6YHKzKsvL/SkK3FKkA==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr7286067a91.11.1798390920290;
        Sun, 27 Dec 2026 09:02:00 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:59 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/14] rcutorture: Remove the temporary directory left by parse-console.sh
Date: Mon, 28 Dec 2026 01:01:01 +0800
Message-ID: <fd7d29cbaa2c16fb2ef88ae6136888ede6893b5c.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

parse-console.sh puts its scratch files next to the directory
created by mktemp -d.  The exit trap removes the files but leaves
an empty directory on every invocation.

Keep both files in the directory and remove it on exit.  Stop if
mktemp fails.

Fixes: 3e9b009c168e ("torture: Convert parse-console.sh to mktemp")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/parse-console.sh | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index a6f1625a5996..8431eb509aba 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -11,11 +11,11 @@
 #
 # Authors: Paul E. McKenney <paulmck@linux.ibm.com>
 
-T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`"
+T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`" || exit 1
 file="$1"
 title="$2"
 
-trap 'rm -f $T.seq $T.diags' 0
+trap 'rm -rf "$T"' 0
 
 . functions.sh
 
@@ -131,36 +131,36 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > $T.seq
+		}' > "$T/seq"
 
 	if grep -q SUCCESS $file
 	then
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat $T.seq`
+			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
 		fi
 		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
 
-console-badness.sh < $file > $T.diags
-if test -s $T.diags
+console-badness.sh < $file > "$T/diags"
+if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
-	# cat $T.diags
+	# cat "$T/diags"
 	summary=""
 	n_badness=`grep -c Badness $file`
 	if test "$n_badness" -ne 0
@@ -208,7 +208,7 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat $T.diags >> $file.diags
+	cat "$T/diags" >> $file.diags
 fi
 for i in $file.*.diags
 do
-- 
2.43.0

